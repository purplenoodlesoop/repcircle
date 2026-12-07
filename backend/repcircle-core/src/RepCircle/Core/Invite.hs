module RepCircle.Core.Invite
  ( Role (..)
  , authorizeRotate
  ) where

import RepCircle.Core.Error (RotateError (..))

data Role
  = Creator
  | Member
  deriving stock (Eq, Show, Enum, Bounded)

authorizeRotate :: Role -> Either RotateError ()
authorizeRotate = \case
  Creator -> Right ()
  Member -> Left RotateNotCreator
