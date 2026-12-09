module Main (main) where

import Control.Concurrent.Async (withAsync)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, readMVar, takeMVar)
import Control.Concurrent.STM (TQueue, TVar, atomically, modifyTVar', newTQueueIO, newTVarIO, readTQueue, readTVarIO, writeTQueue)
import Control.Exception (try)
import Control.Monad (forM_, unless, void)
import Data.Bifunctor (first)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.CaseInsensitive qualified as CI
import Data.Int (Int64)
import Data.ProtoLens (defMessage)
import Data.ProtoLens.Labels ()
import Data.Text qualified as T
import Data.Text.Encoding (encodeUtf8)
import Data.Text.IO qualified as TIO
import Data.Time (getCurrentTime, utctDay)
import Hedgehog
import Lens.Micro ((&), (.~), (^.))
import Network.HTTP.Client qualified as Http
import Network.HTTP.Types (statusCode)
import Peculiar.Rpc qualified as Rpc
import Proto.Repcircle.V1.Board qualified as B
import Proto.Repcircle.V1.Group qualified as G
import RepCircle.Server.Env (Journal (..))
import RepCircle.Server.Main (Config (..), Running (..), run)
import RepCircle.Server.Rpc (BoardClient (..), GroupsClient (..), protocolHeader, protocolVersion)
import System.Exit (exitFailure)
import System.IO.Temp (withSystemTempDirectory)
import System.Timeout (timeout)

main :: IO ()
main = do
  passed <-
    checkParallel $
      Group
        "repcircle-server wire"
        [ ("prop_liveBoard", prop_liveBoard)
        , ("prop_heartbeat", prop_heartbeat)
        , ("prop_streamLimit", prop_streamLimit)
        , ("prop_oldProtocol", prop_oldProtocol)
        , ("prop_static", prop_static)
        , ("prop_resolveInvite", prop_resolveInvite)
        ]
  unless passed exitFailure

data Wire = Wire
  { port :: Int
  , manager :: Http.Manager
  , journal :: TVar [T.Text]
  }

origin :: T.Text
origin = "https://repcircle.example"

served :: (Wire -> IO a) -> IO a
served use =
  withSystemTempDirectory "repcircle-wire" \dir -> withSystemTempDirectory "repcircle-web" \web -> do
    TIO.writeFile (web <> "/index.html") "<!doctype html><title>RepCircle</title>"
    journal <- newTVarIO []
    bound <- newEmptyMVar
    stop <- newEmptyMVar
    manager <- Http.newManager Http.defaultManagerSettings
    let running =
          Running
            { journal = Journal \line -> atomically (modifyTVar' journal (line :))
            , onListening = putMVar bound
            , stopWhen = readMVar stop
            }
        config = Config{host = "127.0.0.1", port = 0, publicOrigin = Just origin, database = dir <> "/repcircle.sqlite", webDir = web}
    withAsync (run running config) \_ -> do
      port <- takeMVar bound
      use Wire{port, manager, journal} <* putMVar stop ()

transport :: Wire -> IO Rpc.Transport
transport wire =
  either (fail . T.unpack) (pure . Rpc.Http1) (Rpc.web wire.manager Rpc.GrpcWeb (T.pack ("http://127.0.0.1:" <> show wire.port)))

options :: Int -> Maybe T.Text -> Rpc.Options
options spoken held =
  Rpc.defaultOptions
    { Rpc.deadline = Just (Rpc.seconds 10)
    , Rpc.requestMetadata =
        Rpc.header protocolHeader (BS8.pack (show spoken))
          <> foldMap (\token -> Rpc.header "authorization" ("Bearer " <> encodeUtf8 token)) held
    }

groups :: Wire -> Int -> Maybe T.Text -> IO GroupsClient
groups wire spoken held = Rpc.client (options spoken held) <$> transport wire

board :: Wire -> T.Text -> IO BoardClient
board wire held = Rpc.client (options protocolVersion (Just held)){Rpc.deadline = Nothing} <$> transport wire

tokenFor :: Char -> T.Text
tokenFor role = T.replicate 64 (T.singleton role)

circle :: Wire -> IO (G.Membership, G.Membership)
circle wire = do
  anonymous <- groups wire protocolVersion Nothing
  created <- anonymous.createGroup (defMessage & #name .~ "Squad" & #nickname .~ "ann" & #timezone .~ "UTC" & #token .~ tokenFor 'a')
  let invite = created ^. #membership . #invite . #code
  joined <- anonymous.joinGroup (defMessage & #invite .~ invite & #nickname .~ "bob" & #token .~ tokenFor 'b')
  pure (created ^. #membership, joined ^. #membership)

watching :: Wire -> T.Text -> (TQueue (Either Rpc.RpcError B.Snapshot) -> IO a) -> IO a
watching wire held use = do
  queue <- newTQueueIO
  remote <- board wire held
  let deliver = atomically . writeTQueue queue
  withAsync
    ( try @Rpc.RpcError (remote.watch defMessage \response -> deliver (Right (response ^. #snapshot)))
        >>= either (deliver . Left) pure
    )
    \_ -> use queue

within :: Int -> TQueue (Either Rpc.RpcError B.Snapshot) -> IO (Either T.Text B.Snapshot)
within micros queue =
  maybe (Left "no snapshot in time") (first (T.pack . show . (.status.code)))
    <$> timeout micros (atomically (readTQueue queue))

until' :: Int -> (B.Snapshot -> Bool) -> TQueue (Either Rpc.RpcError B.Snapshot) -> IO (Maybe ())
until' micros wanted queue =
  timeout micros go
 where
  go = atomically (readTQueue queue) >>= either (const go) (\shot -> unless (wanted shot) go)

totalOf :: T.Text -> B.Snapshot -> Int64
totalOf member shot =
  sum
    [ standing ^. #total
    | leaderboard <- shot ^. #leaderboards
    , leaderboard ^. #activity == B.ACTIVITY_SQUATS
    , standing <- leaderboard ^. #standings
    , standing ^. #memberId == member
    ]

codeOf :: IO a -> IO (Maybe Rpc.Code)
codeOf call = either (Just . (.status.code)) (const Nothing) <$> try @Rpc.RpcError call

prop_liveBoard :: Property
prop_liveBoard = withTests 1 $ property do
  (seen, journal, secrets) <- evalIO $ served \wire -> do
    (creator, joiner) <- circle wire
    today <- T.pack . show . utctDay <$> getCurrentTime
    seen <- watching wire (tokenFor 'b') \queue -> do
      opening <- within 5000000 queue
      remote <- board wire (tokenFor 'a')
      _ <- remote.log (defMessage & #activity .~ B.ACTIVITY_SQUATS & #amount .~ 25 & #day .~ today & #key .~ today <> "/squats/1")
      live <- until' 1000000 ((== 25) . totalOf (creator ^. #memberId)) queue
      anonymous <- groups wire protocolVersion Nothing
      _ <- anonymous.joinGroup (defMessage & #invite .~ creator ^. #invite . #code & #nickname .~ "cy" & #token .~ tokenFor 'c')
      joined <- until' 1000000 ((== 3) . length . standingsOf) queue
      pure (fmap (totalOf (creator ^. #memberId)) opening, live, joined)
    journal <- readTVarIO wire.journal
    pure (seen, journal, [tokenFor 'a', tokenFor 'b', tokenFor 'c', creator ^. #invite . #code, joiner ^. #invite . #code])
  seen === (Right 0, Just (), Just ())
  annotateShow journal
  assert (not (null journal))
  forM_ secrets \secret -> assert (not (any (secret `T.isInfixOf`) journal))

prop_heartbeat :: Property
prop_heartbeat = withTests 1 $ property do
  beats <- evalIO $ served \wire -> do
    _ <- circle wire
    watching wire (tokenFor 'b') \queue -> do
      opening <- within 5000000 queue
      silent <- within 16000000 queue
      pure (void opening, void silent)
  beats === (Right (), Right ())

prop_streamLimit :: Property
prop_streamLimit = withTests 1 $ property do
  (opened, fifth, reopened) <- evalIO $ served \wire -> do
    _ <- circle wire
    let held = tokenFor 'b'
        nest :: Int -> IO a -> IO ([Either T.Text ()], a)
        nest 0 inner = ([],) <$> inner
        nest n inner = watching wire held \queue -> do
          arrived <- within 5000000 queue
          (rest, result) <- nest (n - 1) inner
          pure (void arrived : rest, result)
    (opened, fifth) <- nest 4 (watching wire held (within 5000000))
    reopened <- watching wire held (within 5000000)
    pure (opened, void fifth, void reopened)
  opened === replicate 4 (Right ())
  fifth === Left (T.pack (show Rpc.ResourceExhausted))
  reopened === Right ()

prop_oldProtocol :: Property
prop_oldProtocol = withTests 1 $ property do
  (unary, stream, currentStill) <- evalIO $ served \wire -> do
    old <- groups wire (protocolVersion - 1) Nothing
    unary <- codeOf (old.createGroup (defMessage & #name .~ "Old" & #nickname .~ "old" & #timezone .~ "UTC" & #token .~ tokenFor 'o'))
    remote <- (\t -> Rpc.client (options (protocolVersion - 1) (Just (tokenFor 'o'))) t :: BoardClient) <$> transport wire
    stream <- codeOf (remote.watch defMessage (const (pure ())))
    fresh <- groups wire protocolVersion Nothing
    currentStill <- codeOf (fresh.createGroup (defMessage & #name .~ "New" & #nickname .~ "new" & #timezone .~ "UTC" & #token .~ tokenFor 'n'))
    pure (unary, stream, currentStill)
  unary === Just Rpc.FailedPrecondition
  stream === Just Rpc.FailedPrecondition
  currentStill === Nothing

prop_static :: Property
prop_static = withTests 1 $ property do
  (root, health, escape, refused) <- evalIO $ served \wire -> do
    let get path = Http.httpLbs (Http.parseRequest_ ("http://127.0.0.1:" <> show wire.port <> path)) wire.manager
    root <- get "/"
    health <- get "/healthz"
    escape <- get "/../repcircle.sqlite"
    initial <- Http.parseRequest ("POST http://127.0.0.1:" <> show wire.port <> "/repcircle.v1.Groups/RotateInvite")
    refused <-
      Http.httpLbs
        initial
          { Http.requestHeaders =
              [ ("content-type", "application/grpc-web+proto")
              , ("origin", encodeUtf8 origin)
              , (CI.mk protocolHeader, "0")
              ]
          , Http.requestBody = Http.RequestBodyBS (BS.pack [0, 0, 0, 0, 0])
          }
        wire.manager
    pure (root, health, escape, refused)
  statusCode (Http.responseStatus root) === 200
  lookup "cache-control" (Http.responseHeaders root) === Just "no-cache"
  Http.responseBody root === "<!doctype html><title>RepCircle</title>"
  (statusCode (Http.responseStatus health), Http.responseBody health) === (200, "ok")
  statusCode (Http.responseStatus escape) === 404
  let exposed = foldMap (fmap (CI.mk . BS8.strip) . BS8.split ',') (lookup "access-control-expose-headers" (Http.responseHeaders refused))
  forM_ ["grpc-status", "grpc-message", "grpc-status-details-bin"] \name -> assert ((name :: CI.CI BS.ByteString) `elem` exposed)
  lookup "access-control-allow-origin" (Http.responseHeaders refused) === Just (encodeUtf8 origin)

standingsOf :: B.Snapshot -> [B.Standing]
standingsOf shot = [standing | leaderboard <- shot ^. #leaderboards, leaderboard ^. #activity == B.ACTIVITY_SQUATS, standing <- leaderboard ^. #standings]

prop_resolveInvite :: Property
prop_resolveInvite = withTests 1 $ property do
  (created, resolved, unknown) <- evalIO $ served \wire -> do
    (creator, _) <- circle wire
    anonymous <- groups wire protocolVersion Nothing
    resolved <- try @Rpc.RpcError (anonymous.resolveInvite (defMessage & #invite .~ creator ^. #invite . #code))
    unknown <- codeOf (anonymous.resolveInvite (defMessage & #invite .~ "no-such-invite"))
    pure (creator ^. #groupId, fmap (^. #groupId) resolved, unknown)
  either (\e -> annotateShow e.status.code >> failure) (=== created) resolved
  unknown === Just Rpc.NotFound
