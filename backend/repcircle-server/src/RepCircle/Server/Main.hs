module RepCircle.Server.Main
  ( Environment (..)
  , Config (..)
  , Running (..)
  , runServer
  , configure
  , run
  ) where

import Data.Maybe (fromMaybe)
import Data.Text qualified as T
import Data.Text.Encoding (encodeUtf8)
import Peculiar.Rpc qualified as Rpc
import RepCircle.Server.Db (withDb)
import RepCircle.Server.Env (Env (..), Journal (..), stderrJournal, systemClock, systemRandom)
import RepCircle.Server.Rpc (calls, endpoints)
import RepCircle.Server.Static (site)
import RepCircle.Server.Watch (hubBroadcast, newHub)
import System.Exit (die)
import Text.Read (readMaybe)

{- | The process environment, as read: @LISTEN_ADDR@, @PUBLIC_ORIGIN@,
@DATABASE@ and @WEB_DIR@.
-}
data Environment = Environment
  { listenAddr :: Maybe T.Text
  , publicOrigin :: Maybe T.Text
  , database :: Maybe FilePath
  , webDir :: Maybe FilePath
  }

data Config = Config
  { host :: T.Text
  , port :: Int
  , publicOrigin :: Maybe T.Text
  , database :: FilePath
  , webDir :: FilePath
  }
  deriving stock (Eq, Show)

{- | What the process around the server decides: where it reports, and when
it stops.
-}
data Running = Running
  { journal :: Journal
  , onListening :: Int -> IO ()
  , stopWhen :: IO ()
  }

-- | Serves until SIGTERM or SIGINT, logging to stderr.
runServer :: Environment -> IO ()
runServer environment =
  either (die . T.unpack) (run running) (configure environment)
 where
  running =
    Running
      { journal = stderrJournal
      , onListening = \bound -> stderrJournal.write ("listening on port " <> T.pack (show bound))
      , stopWhen = Rpc.terminated
      }

configure :: Environment -> Either T.Text Config
configure environment = do
  (host, port) <- address (fromMaybe "127.0.0.1:8080" environment.listenAddr)
  database <- required "DATABASE" environment.database
  webDir <- required "WEB_DIR" environment.webDir
  pure Config{host, port, publicOrigin = environment.publicOrigin, database, webDir}
 where
  required name = maybe (Left (name <> " is not set")) Right
  address written = case T.breakOnEnd ":" written of
    (withColon, digits)
      | Just (bracketed, ':') <- T.unsnoc withColon
      , Just port <- readMaybe (T.unpack digits)
      , port >= 0 && port < 65536 ->
          Right (T.dropAround (`elem` ['[', ']']) bracketed, port)
    _ -> Left ("LISTEN_ADDR is not host:port: " <> written)

{- | Opens the database and serves every protocol and the web app on one
listener, until 'stopWhen' returns.
-}
run :: Running -> Config -> IO ()
run running config =
  withDb config.database \db -> do
    hub <- newHub
    let env =
          Env
            { db
            , clock = systemClock
            , random = systemRandom
            , journal = running.journal
            , broadcast = hubBroadcast hub
            }
    Rpc.serveEndpoints
      Rpc.defaultSettings
        { Rpc.host = config.host
        , Rpc.port = config.port
        , Rpc.onListening = running.onListening
        , Rpc.stopWhen = running.stopWhen
        , Rpc.calls = calls running.journal (encodeUtf8 <$> config.publicOrigin)
        , Rpc.beside = Just (site config.webDir)
        }
      (endpoints hub env)
