module RepCircle.Server.Activity
  ( Activity (..)
  , fromProto
  , toProto
  , label
  ) where

import Data.Text qualified as T
import Proto.Repcircle.V1.Board qualified as P
import RepCircle.Core.Error (InputError (..))

data Activity
  = Squats
  | Pushups
  | Steps
  deriving stock (Eq, Ord, Show, Enum, Bounded)

fromProto :: P.Activity -> Either InputError Activity
fromProto = \case
  P.ACTIVITY_SQUATS -> Right Squats
  P.ACTIVITY_PUSHUPS -> Right Pushups
  P.ACTIVITY_STEPS -> Right Steps
  P.ACTIVITY_UNSPECIFIED -> Left UnknownActivity
  P.Activity'Unrecognized _ -> Left UnknownActivity

toProto :: Activity -> P.Activity
toProto = \case
  Squats -> P.ACTIVITY_SQUATS
  Pushups -> P.ACTIVITY_PUSHUPS
  Steps -> P.ACTIVITY_STEPS

label :: Activity -> T.Text
label = T.toLower . T.pack . show
