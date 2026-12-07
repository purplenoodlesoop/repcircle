module RepCircle.Core.LogKey
  ( LogKey
  , logKey
  , logKeyText
  , LogDecision (..)
  , decideLog
  ) where

import Data.Text (Text)
import Data.Text qualified as T
import Data.Time (Day)
import RepCircle.Core.Error (InputError (..), LogError (..))
import RepCircle.Core.Limits (Usage, admitEntry)
import RepCircle.Core.Validation (Amount)

newtype LogKey = LogKey Text
  deriving stock (Eq, Ord, Show)

data LogDecision
  = AlreadyLogged
  | Add
  deriving stock (Eq, Show, Enum, Bounded)

logKey :: Text -> Either InputError LogKey
logKey text
  | T.null text || T.length text > 64 = Left MalformedKey
  | otherwise = Right (LogKey text)

logKeyText :: LogKey -> Text
logKeyText (LogKey text) = text

decideLog :: Bool -> Day -> Day -> Usage -> Amount -> Either LogError LogDecision
decideLog seen current requested usage added
  | seen = Right AlreadyLogged
  | requested /= current = Left LogDayNotCurrent
  | otherwise = either (Left . LogLimited) (const (Right Add)) (admitEntry usage added)
