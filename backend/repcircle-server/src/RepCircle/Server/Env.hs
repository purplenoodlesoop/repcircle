module RepCircle.Server.Env
  ( Clock (..)
  , Random (..)
  , Journal (..)
  , Broadcast (..)
  , Env (..)
  , HasDb (..)
  , HasClock (..)
  , HasRandom (..)
  , HasJournal (..)
  , HasBroadcast (..)
  , systemClock
  , systemRandom
  , stderrJournal
  ) where

import Data.ByteString (ByteString)
import Data.Text qualified as T
import Data.Text.IO qualified as TIO
import Data.Time (UTCTime, getCurrentTime)
import RepCircle.Server.Db (Db)
import System.Entropy (getEntropy)
import System.IO (stderr)

newtype Clock = Clock {now :: IO UTCTime}

newtype Random = Random {bytes :: Int -> IO ByteString}

newtype Journal = Journal {write :: T.Text -> IO ()}

newtype Broadcast = Broadcast {publish :: T.Text -> IO ()}

data Env = Env
  { db :: Db
  , clock :: Clock
  , random :: Random
  , journal :: Journal
  , broadcast :: Broadcast
  }

class HasDb env where getDb :: env -> Db

class HasClock env where getClock :: env -> Clock

class HasRandom env where getRandom :: env -> Random

class HasJournal env where getJournal :: env -> Journal

class HasBroadcast env where getBroadcast :: env -> Broadcast

instance HasDb Env where getDb env = env.db

instance HasClock Env where getClock env = env.clock

instance HasRandom Env where getRandom env = env.random

instance HasJournal Env where getJournal env = env.journal

instance HasBroadcast Env where getBroadcast env = env.broadcast

systemClock :: Clock
systemClock = Clock getCurrentTime

systemRandom :: Random
systemRandom = Random getEntropy

stderrJournal :: Journal
stderrJournal = Journal (TIO.hPutStrLn stderr)
