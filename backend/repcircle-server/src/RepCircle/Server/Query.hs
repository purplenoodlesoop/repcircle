module RepCircle.Server.Query
  ( memberByToken
  , groupOf
  , inviteGroup
  , groupById
  , groupMembers
  , currentInvite
  , replaceInvite
  , countGroups
  , countMembers
  ) where

import Data.Int (Int64)
import Data.Text qualified as T
import Database.Beam
  ( aggregate_
  , all_
  , countAll_
  , delete
  , filter_
  , insert
  , insertValues
  , runDelete
  , runInsert
  , runSelectReturningList
  , runSelectReturningOne
  , select
  , val_
  , (==.)
  )
import RepCircle.Server.Schema
  ( Group
  , GroupT (..)
  , Invite
  , InviteT (..)
  , Member
  , MemberT (..)
  , PrimaryKey (GroupKey)
  , RepCircleDb (..)
  , Store
  , repCircleDb
  )

memberByToken :: (Store be m) => T.Text -> m (Maybe Member)
memberByToken hashed =
  runSelectReturningOne (select (filter_ (\member -> member.tokenHash ==. val_ hashed) (all_ repCircleDb.members)))

groupOf :: Member -> T.Text
groupOf Member{group = GroupKey owner} = owner

inviteGroup :: Invite -> T.Text
inviteGroup Invite{group = GroupKey owner} = owner

groupById :: (Store be m) => T.Text -> m (Maybe Group)
groupById wanted =
  runSelectReturningOne (select (filter_ (\group -> group.id ==. val_ wanted) (all_ repCircleDb.groups)))

groupMembers :: (Store be m) => T.Text -> m [Member]
groupMembers wanted =
  runSelectReturningList (select (filter_ (\Member{group = GroupKey owner} -> owner ==. val_ wanted) (all_ repCircleDb.members)))

currentInvite :: (Store be m) => T.Text -> m (Maybe Invite)
currentInvite hashed =
  runSelectReturningOne (select (filter_ (\invite -> invite.hash ==. val_ hashed) (all_ repCircleDb.invites)))

replaceInvite :: (Store be m) => T.Text -> T.Text -> m ()
replaceInvite owner hashed = do
  runDelete (delete repCircleDb.invites (\Invite{group = GroupKey of'} -> of' ==. val_ owner))
  runInsert (insert repCircleDb.invites (insertValues [Invite{hash = hashed, group = GroupKey owner}]))

countGroups :: (Store be m) => m Int
countGroups = counted <$> runSelectReturningOne (select (aggregate_ (const countAll_) (all_ repCircleDb.groups)))

countMembers :: (Store be m) => T.Text -> m Int
countMembers wanted =
  counted
    <$> runSelectReturningOne
      (select (aggregate_ (const countAll_) (filter_ (\Member{group = GroupKey owner} -> owner ==. val_ wanted) (all_ repCircleDb.members))))

counted :: Maybe Int64 -> Int
counted = fromIntegral . sum
