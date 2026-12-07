module RepCircle.Core.Limits
  ( Usage (..)
  , maxCircles
  , maxMembers
  , maxStreams
  , maxEntriesPerDay
  , maxDayTotal
  , admitCircle
  , admitMember
  , admitStream
  , admitEntry
  ) where

import Data.Int (Int64)
import GHC.Generics (Generic)
import RepCircle.Core.Error (LimitError (..))
import RepCircle.Core.Validation (Amount, amountValue)

data Usage = Usage
  { entries :: Int
  , total :: Int64
  }
  deriving stock (Eq, Show, Generic)

maxCircles :: Int
maxCircles = 100

maxMembers :: Int
maxMembers = 50

maxStreams :: Int
maxStreams = 4

maxEntriesPerDay :: Int
maxEntriesPerDay = 2000

maxDayTotal :: Int64
maxDayTotal = 1000000

admitCircle :: Int -> Either LimitError ()
admitCircle = below maxCircles TooManyCircles

admitMember :: Int -> Either LimitError ()
admitMember = below maxMembers TooManyMembers

admitStream :: Int -> Either LimitError ()
admitStream = below maxStreams TooManyStreams

admitEntry :: Usage -> Amount -> Either LimitError ()
admitEntry usage added
  | usage.entries >= maxEntriesPerDay = Left TooManyEntries
  | usage.total + amountValue added > maxDayTotal = Left DayTotalExceeded
  | otherwise = Right ()

below :: Int -> LimitError -> Int -> Either LimitError ()
below limit failure existing
  | existing < limit = Right ()
  | otherwise = Left failure
