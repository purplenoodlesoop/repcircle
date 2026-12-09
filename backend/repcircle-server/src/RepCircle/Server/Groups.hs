module RepCircle.Server.Groups
  ( createGroup
  , joinGroup
  , rotateInvite
  , resolveInvite
  ) where

import Data.ProtoLens (defMessage)
import Data.ProtoLens.Labels ()
import Data.Text qualified as T
import Database.Beam (insert, insertValues, runInsert)
import Lens.Micro ((&), (.~), (^.))
import Proto.Repcircle.V1.Group qualified as P
import RepCircle.Core.Day (zone, zoneName)
import RepCircle.Core.Error (CreateError (..), JoinError (..))
import RepCircle.Core.Invite (authorizeRotate)
import RepCircle.Core.Invite qualified as Role
import RepCircle.Core.Limits (admitCircle, admitMember)
import RepCircle.Core.Validation (name, nameText, nickname, nicknameText, token, tokenText)
import RepCircle.Server.Db (atomically)
import RepCircle.Server.Env (Broadcast (..), HasBroadcast (..), HasDb (..), HasJournal (..), HasRandom, Journal (..))
import RepCircle.Server.Errors (Failure (..))
import RepCircle.Server.Query (countGroups, countMembers, currentInvite, groupOf, inviteGroup, memberByToken, replaceInvite)
import RepCircle.Server.Schema (GroupT (..), MemberT (..), PrimaryKey (GroupKey), RepCircleDb (..), repCircleDb)
import RepCircle.Server.Secret (digest, fingerprint, fresh)

createGroup :: (HasDb env, HasRandom env, HasJournal env) => env -> P.CreateGroupRequest -> IO (Either Failure P.CreateGroupResponse)
createGroup env request =
  case validated of
    Left problem -> pure (Left (CreateFailed (CreateInvalid problem)))
    Right (groupName, nick, groupZone, held) -> do
      groupId <- fresh env 16
      memberId <- fresh env 16
      invite <- fresh env 32
      outcome <- atomically (getDb env) do
        existing <- memberByToken (digest (tokenText held))
        case existing of
          Just member
            | member.creator && member.request == asked -> do
                replaceInvite (groupOf member) (digest invite)
                pure (Right (groupOf member, member.id))
            | otherwise -> pure (Left (CreateFailed CreateTokenTaken))
          Nothing -> do
            circles <- countGroups
            case admitCircle circles of
              Left limit -> pure (Left (CreateFailed (CreateLimited limit)))
              Right () -> do
                runInsert (insert repCircleDb.groups (insertValues [Group{id = groupId, name = nameText groupName, timezone = zoneName groupZone}]))
                runInsert
                  ( insert
                      repCircleDb.members
                      ( insertValues
                          [ Member
                              { id = memberId
                              , group = GroupKey groupId
                              , tokenHash = digest (tokenText held)
                              , request = asked
                              , nickname = nicknameText nick
                              , creator = True
                              }
                          ]
                      )
                  )
                replaceInvite groupId (digest invite)
                pure (Right (groupId, memberId))
      traverse
        ( \(owner, member) -> do
            (getJournal env).write ("enrolled creator " <> member <> " in " <> owner)
            pure (defMessage & #membership .~ membership owner member invite)
        )
        outcome
 where
  asked = fingerprint request
  validated = do
    groupName <- name (request ^. #name)
    nick <- nickname (request ^. #nickname)
    groupZone <- zone (request ^. #timezone)
    held <- token (request ^. #token)
    pure (groupName, nick, groupZone, held)

joinGroup :: (HasDb env, HasRandom env, HasJournal env, HasBroadcast env) => env -> P.JoinGroupRequest -> IO (Either Failure P.JoinGroupResponse)
joinGroup env request =
  case validated of
    Left problem -> pure (Left (JoinFailed (JoinInvalid problem)))
    Right (nick, held) -> do
      memberId <- fresh env 16
      outcome <- atomically (getDb env) do
        existing <- memberByToken (digest (tokenText held))
        case existing of
          Just member
            | not member.creator && member.request == asked -> do
                live <- currentInvite (digest invite)
                let shown = case live of
                      Just found | inviteGroup found == groupOf member -> invite
                      _ -> ""
                pure (Right (groupOf member, member.id, shown))
            | otherwise -> pure (Left (JoinFailed JoinTokenTaken))
          Nothing -> do
            live <- currentInvite (digest invite)
            case live of
              Nothing -> pure (Left (JoinFailed JoinUnknownInvite))
              Just found -> do
                let owner = inviteGroup found
                present <- countMembers owner
                case admitMember present of
                  Left limit -> pure (Left (JoinFailed (JoinLimited limit)))
                  Right () -> do
                    runInsert
                      ( insert
                          repCircleDb.members
                          ( insertValues
                              [ Member
                                  { id = memberId
                                  , group = GroupKey owner
                                  , tokenHash = digest (tokenText held)
                                  , request = asked
                                  , nickname = nicknameText nick
                                  , creator = False
                                  }
                              ]
                          )
                      )
                    pure (Right (owner, memberId, invite))
      traverse
        ( \(owner, member, shown) -> do
            (getJournal env).write ("enrolled member " <> member <> " in " <> owner)
            (getBroadcast env).publish owner
            pure (defMessage & #membership .~ membership owner member shown)
        )
        outcome
 where
  asked = fingerprint request
  invite = request ^. #invite
  validated = do
    nick <- nickname (request ^. #nickname)
    held <- token (request ^. #token)
    pure (nick, held)

rotateInvite :: (HasDb env, HasRandom env, HasJournal env) => env -> T.Text -> P.RotateInviteRequest -> IO (Either Failure P.RotateInviteResponse)
rotateInvite env held _ = do
  invite <- fresh env 32
  outcome <- atomically (getDb env) do
    existing <- memberByToken (digest held)
    case existing of
      Nothing -> pure (Left UnknownToken)
      Just member -> case authorizeRotate (if member.creator then Role.Creator else Role.Member) of
        Left refused -> pure (Left (RotateFailed refused))
        Right () -> do
          replaceInvite (groupOf member) (digest invite)
          pure (Right (groupOf member))
  traverse
    ( \owner -> do
        (getJournal env).write ("rotated the invite of " <> owner)
        pure (defMessage & #invite .~ (defMessage & #code .~ invite))
    )
    outcome

resolveInvite :: (HasDb env) => env -> P.ResolveInviteRequest -> IO (Either Failure P.ResolveInviteResponse)
resolveInvite env request
  | T.null invite = pure (Left (JoinFailed JoinUnknownInvite))
  | otherwise = do
      live <- atomically (getDb env) (currentInvite (digest invite))
      pure case live of
        Nothing -> Left (JoinFailed JoinUnknownInvite)
        Just found -> Right (defMessage & #groupId .~ inviteGroup found)
 where
  invite = request ^. #invite

membership :: T.Text -> T.Text -> T.Text -> P.Membership
membership owner member invite =
  defMessage
    & #groupId .~ owner
    & #memberId .~ member
    & #invite .~ (defMessage & #code .~ invite)
