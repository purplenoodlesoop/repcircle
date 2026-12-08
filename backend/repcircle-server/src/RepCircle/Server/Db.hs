module RepCircle.Server.Db
  ( Db (..)
  , SchemaMismatch (..)
  , withDb
  , atomically
  ) where

import Control.Concurrent.MVar (newMVar, withMVar)
import Control.Exception (Exception, bracket, throwIO)
import Control.Monad (when)
import Data.Text qualified as T
import Database.Beam.Migrate (CheckedDatabaseSettings, defaultMigratableDbSettings)
import Database.Beam.Migrate.Simple (VerificationResult (..), createSchema, verifySchema)
import Database.Beam.Sqlite (Sqlite, runBeamSqlite)
import Database.Beam.Sqlite.Migrate (migrationBackend)
import Database.SQLite.Simple (Connection, Only (..), close, execute_, open, query_, withTransaction)
import RepCircle.Server.Schema (RepCircleDb, Store)

newtype Db = Db
  { transact :: forall a. (forall be m. (Store be m) => m a) -> IO a
  }

newtype SchemaMismatch = SchemaMismatch T.Text
  deriving stock (Show)
  deriving anyclass (Exception)

withDb :: FilePath -> (Db -> IO a) -> IO a
withDb path use =
  bracket (open path) close \conn -> do
    migrate conn
    lock <- newMVar ()
    use
      Db
        { transact = \action -> withMVar lock \() -> withTransaction conn (runBeamSqlite conn action)
        }

checked :: CheckedDatabaseSettings Sqlite RepCircleDb
checked = defaultMigratableDbSettings

migrate :: Connection -> IO ()
migrate conn = do
  version <- query_ conn "PRAGMA user_version"
  when (version == [Only (0 :: Int)]) do
    withTransaction conn do
      runBeamSqlite conn (createSchema migrationBackend checked)
      execute_ conn "CREATE UNIQUE INDEX members_token_hash ON members (hash)"
      execute_ conn "CREATE UNIQUE INDEX invites_group ON invites (group__id)"
      execute_ conn "PRAGMA user_version = 1"
  verdict <- runBeamSqlite conn (verifySchema migrationBackend checked)
  case verdict of
    VerificationSucceeded -> pure ()
    VerificationFailed missing -> throwIO (SchemaMismatch (T.pack (show missing)))

atomically :: Db -> (forall be m. (Store be m) => m a) -> IO a
atomically Db{transact} = transact
