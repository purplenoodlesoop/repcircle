module Main (main) where

import Data.Text qualified as T
import RepCircle.Server.Main (Environment (..), runServer)
import System.Environment (lookupEnv)

main :: IO ()
main = do
  listenAddr <- fmap T.pack <$> lookupEnv "LISTEN_ADDR"
  publicOrigin <- fmap T.pack <$> lookupEnv "PUBLIC_ORIGIN"
  database <- lookupEnv "DATABASE"
  webDir <- lookupEnv "WEB_DIR"
  runServer Environment{listenAddr, publicOrigin, database, webDir}
