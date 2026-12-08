module RepCircle.Server.Board
  ( logEntry
  , snapshot
  ) where

import Control.Monad (join, when)
import Data.Int (Int64)
import Data.Map.Strict qualified as Map
import Data.Maybe (isJust)
import Data.ProtoLens (defMessage)
import Data.ProtoLens.Labels ()
import Data.Text qualified as T
import Data.Time (UTCTime)
import Database.Beam
  ( aggregate_
  , all_
  , countAll_
  , filter_
  , group_
  , insert
  , insertValues
  , runInsert
  , runSelectReturningList
  , runSelectReturningOne
  , select
  , sum_
  , val_
  , (&&.)
  , (==.)
  )
import Lens.Micro ((&), (.~), (^.))
import Proto.Repcircle.V1.Board qualified as P
import RepCircle.Core.Day (dayOf, parseDay, renderDay, zone)
import RepCircle.Core.Error (LogError (..))
import RepCircle.Core.Limits (Usage (..))
import RepCircle.Core.LogKey (LogDecision (..), decideLog, logKey, logKeyText)
import RepCircle.Core.Ranking (Ranked (..), Standing (..), rank)
import RepCircle.Core.Validation (amount, amountValue)
import RepCircle.Server.Activity (Activity, fromProto, label, toProto)
import RepCircle.Server.Db (atomically)
import RepCircle.Server.Env (Broadcast (..), Clock (..), HasBroadcast (..), HasClock (..), HasDb (..))
import RepCircle.Server.Errors (Failure (..))
import RepCircle.Server.Query (groupById, groupMembers, groupOf, memberByToken)
import RepCircle.Server.Schema (EntryT (..), GroupT (..), Member, MemberT (..), PrimaryKey (GroupKey, MemberKey), RepCircleDb (..), Store, repCircleDb)
import RepCircle.Server.Secret (digest)

logEntry :: (HasDb env, HasClock env, HasBroadcast env) => env -> T.Text -> P.LogRequest -> IO (Either Failure P.LogResponse)
logEntry env held request = do
  at <- (getClock env).now
  outcome <- atomically (getDb env) do
    existing <- memberByToken (digest held)
    case (existing, validated) of
      (Nothing, _) -> pure (Left UnknownToken)
      (Just _, Left problem) -> pure (Left (LogFailed (LogInvalid problem)))
      (Just member, Right (activity, added, requested, key)) -> do
        found <- groupById (groupOf member)
        case zone . (.timezone) <$> found of
          Just (Right groupZone) -> do
            let current = dayOf groupZone at
            seen <- loggedAlready member.id (logKeyText key)
            spent <- usage member.id (renderDay current) (label activity)
            case decideLog seen current requested spent added of
              Left refused -> pure (Left (LogFailed refused))
              Right AlreadyLogged -> fmap (False,) <$> board at member
              Right Add -> do
                runInsert
                  ( insert
                      repCircleDb.entries
                      ( insertValues
                          [ Entry
                              { member = MemberKey member.id
                              , key = logKeyText key
                              , day = renderDay current
                              , activity = label activity
                              , amount = amountValue added
                              }
                          ]
                      )
                  )
                fmap (True,) <$> board at member
          _ -> pure (Left UnreadableGroup)
  traverse
    ( \(changed, (owner, standings)) -> do
        when changed ((getBroadcast env).publish owner)
        pure (defMessage & #snapshot .~ standings)
    )
    outcome
 where
  validated = do
    activity <- fromProto (request ^. #activity)
    added <- amount (request ^. #amount)
    requested <- parseDay (request ^. #day)
    key <- logKey (request ^. #key)
    pure (activity, added, requested, key)

snapshot :: (HasDb env, HasClock env) => env -> T.Text -> IO (Either Failure P.Snapshot)
snapshot env held = do
  at <- (getClock env).now
  atomically (getDb env) do
    existing <- memberByToken (digest held)
    case existing of
      Nothing -> pure (Left UnknownToken)
      Just member -> fmap snd <$> board at member

board :: (Store be m) => UTCTime -> Member -> m (Either Failure (T.Text, P.Snapshot))
board at member = do
  found <- groupById (groupOf member)
  case found of
    Nothing -> pure (Left UnreadableGroup)
    Just group -> case zone group.timezone of
      Left _ -> pure (Left UnreadableGroup)
      Right groupZone -> do
        let today = renderDay (dayOf groupZone at)
        everyone <- groupMembers group.id
        sums <- totals group.id today
        let standings activity =
              rank
                [ Standing{memberId = other.id, nickname = other.nickname, total = Map.findWithDefault 0 (other.id, label activity) sums}
                | other <- everyone
                ]
            leaderboard activity =
              defMessage
                & #activity .~ toProto activity
                & #standings .~ fmap standing (standings activity)
        pure
          ( Right
              ( group.id
              , defMessage
                  & #groupId .~ group.id
                  & #name .~ group.name
                  & #timezone .~ group.timezone
                  & #day .~ today
                  & #creatorMemberId .~ mconcat [other.id | other <- everyone, other.creator]
                  & #leaderboards .~ fmap leaderboard [minBound .. maxBound :: Activity]
              )
          )

standing :: Ranked -> P.Standing
standing placed =
  defMessage
    & #memberId .~ placed.standing.memberId
    & #nickname .~ placed.standing.nickname
    & #total .~ placed.standing.total
    & #rank .~ fromIntegral placed.rank

totals :: (Store be m) => T.Text -> T.Text -> m (Map.Map (T.Text, T.Text) Int64)
totals owner today = do
  rows <-
    runSelectReturningList
      ( select
          ( aggregate_
              (\(entry, holder) -> (group_ holder, group_ entry.activity, sum_ entry.amount))
              do
                member <- filter_ (\Member{group = GroupKey of'} -> of' ==. val_ owner) (all_ repCircleDb.members)
                entry <- filter_ (\Entry{member = MemberKey holder, day} -> holder ==. member.id &&. day ==. val_ today) (all_ repCircleDb.entries)
                pure (entry, member.id)
          )
      )
  pure (Map.fromList [((holder, activity), sum total) | (holder, activity, total) <- rows])

loggedAlready :: (Store be m) => T.Text -> T.Text -> m Bool
loggedAlready holder key =
  isJust
    <$> runSelectReturningOne
      ( select
          ( filter_
              (\Entry{member = MemberKey owner, key = stored} -> owner ==. val_ holder &&. stored ==. val_ key)
              (all_ repCircleDb.entries)
          )
      )

usage :: (Store be m) => T.Text -> T.Text -> T.Text -> m Usage
usage holder today activity = do
  counted <-
    runSelectReturningOne
      (select (aggregate_ (const countAll_) (filter_ (\Entry{member = MemberKey owner, day} -> owner ==. val_ holder &&. day ==. val_ today) (all_ repCircleDb.entries))))
  summed <-
    runSelectReturningOne
      ( select
          ( aggregate_
              (\entry -> sum_ entry.amount)
              ( filter_
                  (\Entry{member = MemberKey owner, day, activity = kind} -> owner ==. val_ holder &&. day ==. val_ today &&. kind ==. val_ activity)
                  (all_ repCircleDb.entries)
              )
          )
      )
  pure Usage{entries = fromIntegral (sum counted :: Int64), total = sum (join summed)}
