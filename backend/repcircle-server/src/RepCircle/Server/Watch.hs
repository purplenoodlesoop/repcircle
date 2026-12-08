module RepCircle.Server.Watch
  ( Hub
  , newHub
  , hubBroadcast
  , heartbeat
  , withStream
  , follow
  ) where

import Control.Applicative ((<|>))
import Control.Concurrent.STM (STM, TVar, atomically, check, modifyTVar', newTVarIO, readTVar, registerDelay)
import Control.Exception (bracket)
import Data.Foldable (for_)
import Data.Map.Strict qualified as Map
import Data.Text qualified as T
import RepCircle.Core.Limits (admitStream)
import RepCircle.Server.Env (Broadcast (..))

-- | Which groups changed, and how many streams each member holds open.
data Hub = Hub
  { versions :: TVar (Map.Map T.Text Int)
  , streams :: TVar (Map.Map T.Text Int)
  }

newHub :: IO Hub
newHub = Hub <$> newTVarIO Map.empty <*> newTVarIO Map.empty

-- | Publishing a group wakes every stream that follows it.
hubBroadcast :: Hub -> Broadcast
hubBroadcast hub = Broadcast \group -> atomically (modifyTVar' hub.versions (Map.insertWith (+) group 1))

-- | The longest a stream stays silent, in microseconds.
heartbeat :: Int
heartbeat = 15000000

{- | Runs the action as one of the holder's open streams, or gives 'Nothing'
when the holder already has as many open as the limit allows.
-}
withStream :: Hub -> T.Text -> IO a -> IO (Maybe a)
withStream hub holder action = bracket acquire release (traverse (const action))
 where
  acquire = atomically do
    open <- Map.findWithDefault 0 holder <$> readTVar hub.streams
    case admitStream open of
      Left _ -> pure Nothing
      Right () -> Just () <$ modifyTVar' hub.streams (Map.insertWith (+) holder 1)
  release admitted =
    for_ admitted \() -> atomically (modifyTVar' hub.streams (Map.update (\open -> if open <= 1 then Nothing else Just (open - 1)) holder))

{- | Emits now, after every change to the group, and after a heartbeat of
silence, until emitting throws.
-}
follow :: Hub -> T.Text -> IO () -> IO a
follow hub group emit = go =<< atomically current
 where
  current :: STM Int
  current = Map.findWithDefault 0 group <$> readTVar hub.versions
  go seen = do
    emit
    timer <- registerDelay heartbeat
    next <-
      atomically
        ( (current >>= \version -> version <$ check (version /= seen))
            <|> (readTVar timer >>= check >> current)
        )
    go next
