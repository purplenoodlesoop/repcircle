module RepCircle.Server.Watch
  ( Hub
  , newHub
  , hubBroadcast
  , withStream
  , follow
  ) where

import Control.Applicative ((<|>))
import Control.Concurrent (threadDelay)
import Control.Concurrent.STM (STM, TVar, atomically, check, modifyTVar', newTVarIO, readTVar, registerDelay, retry)
import Control.Exception (bracket)
import Data.Either (isRight)
import Data.Foldable (for_)
import Data.Map.Strict qualified as Map
import Data.Text qualified as T
import RepCircle.Core.Limits (admitStream)
import RepCircle.Server.Env (Broadcast (..))

data Hub = Hub
  { versions :: TVar (Map.Map T.Text Int)
  , streams :: TVar (Map.Map T.Text Int)
  , probes :: TVar (Map.Map T.Text Int)
  }

data Wake = Changed Int | Probed Int | Quiet

newHub :: IO Hub
newHub = Hub <$> newTVarIO Map.empty <*> newTVarIO Map.empty <*> newTVarIO Map.empty

hubBroadcast :: Hub -> Broadcast
hubBroadcast hub = Broadcast (atomically . bump hub.versions)

heartbeat :: Int
heartbeat = 15000000

probeGap :: Int
probeGap = 250000

probeWait :: Int
probeWait = 1500000

withStream :: Hub -> T.Text -> IO a -> IO (Maybe a)
withStream hub holder action = bracket acquire release (traverse (const action))
 where
  acquire =
    atomically admit >>= \case
      Just () -> pure (Just ())
      Nothing -> do
        atomically (bump hub.probes holder)
        timer <- registerDelay probeWait
        atomically ((admit >>= maybe retry (pure . Just)) <|> Nothing <$ (readTVar timer >>= check))
  admit = do
    open <- Map.findWithDefault 0 holder <$> readTVar hub.streams
    if isRight (admitStream open) then Just () <$ bump hub.streams holder else pure Nothing
  release admitted =
    for_ admitted \() -> atomically (modifyTVar' hub.streams (Map.update (\open -> if open <= 1 then Nothing else Just (open - 1)) holder))

follow :: Hub -> T.Text -> T.Text -> IO () -> IO a
follow hub group holder emit = go =<< atomically marks
 where
  marks = (,) <$> version <*> probe
  version :: STM Int
  version = Map.findWithDefault 0 group <$> readTVar hub.versions
  probe :: STM Int
  probe = Map.findWithDefault 0 holder <$> readTVar hub.probes
  go (seen, asked) = do
    emit
    timer <- registerDelay heartbeat
    woken <-
      atomically
        ( (version >>= \now -> Changed now <$ check (now /= seen))
            <|> (probe >>= \now -> Probed now <$ check (now /= asked))
            <|> Quiet <$ (readTVar timer >>= check)
        )
    case woken of
      Changed now -> go (now, asked)
      Probed now -> emit >> threadDelay probeGap >> go (seen, now)
      Quiet -> atomically marks >>= \(now, _) -> go (now, asked)

bump :: TVar (Map.Map T.Text Int) -> T.Text -> STM ()
bump counts key = modifyTVar' counts (Map.insertWith (+) key 1)
