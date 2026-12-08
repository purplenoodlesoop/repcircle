module RepCircle.Core.Error
  ( InputError (..)
  , LimitError (..)
  , CreateError (..)
  , JoinError (..)
  , RotateError (..)
  , LogError (..)
  ) where

data InputError
  = NameLength
  | NicknameLength
  | UnknownTimezone
  | AmountOutOfRange
  | MalformedDay
  | MalformedKey
  | MalformedToken
  | UnknownActivity
  deriving stock (Eq, Show, Enum, Bounded)

data LimitError
  = TooManyCircles
  | TooManyMembers
  | TooManyStreams
  | TooManyEntries
  | DayTotalExceeded
  deriving stock (Eq, Show, Enum, Bounded)

data CreateError
  = CreateInvalid InputError
  | CreateLimited LimitError
  | CreateTokenTaken
  deriving stock (Eq, Show)

data JoinError
  = JoinInvalid InputError
  | JoinLimited LimitError
  | JoinUnknownInvite
  | JoinTokenTaken
  deriving stock (Eq, Show)

data RotateError
  = RotateNotCreator
  deriving stock (Eq, Show, Enum, Bounded)

data LogError
  = LogInvalid InputError
  | LogLimited LimitError
  | LogDayNotCurrent
  deriving stock (Eq, Show)
