{-# LANGUAGE StrictData #-}

module RepCircle.Server.Schema
  ( GroupT (..)
  , MemberT (..)
  , InviteT (..)
  , EntryT (..)
  , PrimaryKey (GroupKey, MemberKey, InviteKey, EntryKey)
  , Group
  , Member
  , Invite
  , Entry
  , RepCircleDb (..)
  , Store
  , repCircleDb
  ) where

import Data.Int (Int64)
import Data.Text qualified as T
import Database.Beam
  ( Beamable
  , C
  , Database
  , DatabaseSettings
  , FromBackendRow
  , HasQBuilder
  , HasSqlEqualityCheck
  , Identity
  , MonadBeam
  , PrimaryKey
  , Table (..)
  , TableEntity
  , defaultDbSettings
  )
import Database.Beam.Backend (BeamSqlBackend, BeamSqlBackendCanSerialize)
import GHC.Generics (Generic)

data GroupT f = Group
  { id :: C f T.Text
  , name :: C f T.Text
  , timezone :: C f T.Text
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

type Group = GroupT Identity

instance Table GroupT where
  data PrimaryKey GroupT f = GroupKey (C f T.Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey group = GroupKey group.id

data MemberT f = Member
  { id :: C f T.Text
  , group :: PrimaryKey GroupT f
  , tokenHash :: C f T.Text
  , request :: C f T.Text
  , nickname :: C f T.Text
  , creator :: C f Bool
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

type Member = MemberT Identity

instance Table MemberT where
  data PrimaryKey MemberT f = MemberKey (C f T.Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey member = MemberKey member.id

data InviteT f = Invite
  { hash :: C f T.Text
  , group :: PrimaryKey GroupT f
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

type Invite = InviteT Identity

instance Table InviteT where
  data PrimaryKey InviteT f = InviteKey (C f T.Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey invite = InviteKey invite.hash

data EntryT f = Entry
  { member :: PrimaryKey MemberT f
  , key :: C f T.Text
  , day :: C f T.Text
  , activity :: C f T.Text
  , amount :: C f Int64
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

type Entry = EntryT Identity

instance Table EntryT where
  data PrimaryKey EntryT f = EntryKey (PrimaryKey MemberT f) (C f T.Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey entry = EntryKey entry.member entry.key

data RepCircleDb f = RepCircleDb
  { groups :: f (TableEntity GroupT)
  , members :: f (TableEntity MemberT)
  , invites :: f (TableEntity InviteT)
  , entries :: f (TableEntity EntryT)
  }
  deriving stock (Generic)
  deriving anyclass (Database be)

repCircleDb :: DatabaseSettings be RepCircleDb
repCircleDb = defaultDbSettings

type Store be m =
  ( BeamSqlBackend be
  , HasQBuilder be
  , MonadBeam be m
  , BeamSqlBackendCanSerialize be T.Text
  , BeamSqlBackendCanSerialize be Int64
  , BeamSqlBackendCanSerialize be Bool
  , FromBackendRow be T.Text
  , FromBackendRow be Int64
  , FromBackendRow be Bool
  , FromBackendRow be (Maybe Int64)
  , HasSqlEqualityCheck be T.Text
  , HasSqlEqualityCheck be Bool
  )
