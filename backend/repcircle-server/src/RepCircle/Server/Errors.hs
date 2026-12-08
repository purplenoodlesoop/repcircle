module RepCircle.Server.Errors
  ( Failure (..)
  , Code (..)
  , code
  ) where

import RepCircle.Core.Error (CreateError (..), JoinError (..), LogError (..), RotateError (..))

data Failure
  = CreateFailed CreateError
  | JoinFailed JoinError
  | RotateFailed RotateError
  | LogFailed LogError
  | UnknownToken
  | UnreadableGroup
  deriving stock (Eq, Show)

data Code
  = InvalidArgument
  | Unauthenticated
  | NotFound
  | AlreadyExists
  | PermissionDenied
  | FailedPrecondition
  | ResourceExhausted
  | Internal
  deriving stock (Eq, Show, Enum, Bounded)

code :: Failure -> Code
code = \case
  CreateFailed (CreateInvalid _) -> InvalidArgument
  CreateFailed (CreateLimited _) -> ResourceExhausted
  CreateFailed CreateTokenTaken -> AlreadyExists
  JoinFailed (JoinInvalid _) -> InvalidArgument
  JoinFailed (JoinLimited _) -> ResourceExhausted
  JoinFailed JoinUnknownInvite -> NotFound
  JoinFailed JoinTokenTaken -> AlreadyExists
  RotateFailed RotateNotCreator -> PermissionDenied
  LogFailed (LogInvalid _) -> InvalidArgument
  LogFailed (LogLimited _) -> ResourceExhausted
  LogFailed LogDayNotCurrent -> FailedPrecondition
  UnknownToken -> Unauthenticated
  UnreadableGroup -> Internal
