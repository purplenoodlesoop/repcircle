{-# LANGUAGE TemplateHaskell #-}

module RepCircle.Server.Rpc
  ( GroupsServer (..)
  , GroupsClient (..)
  , BoardServer (..)
  , BoardClient (..)
  , endpoints
  , calls
  , protocolHeader
  , protocolVersion
  ) where

import Control.Exception (SomeAsyncException, SomeException (..), fromException, throwIO)
import Control.Monad (unless)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Maybe (isJust)
import Data.ProtoLens (defMessage)
import Data.ProtoLens.Labels ()
import Data.Text qualified as T
import Data.Text.Encoding (decodeUtf8Lenient)
import Data.Typeable (typeOf)
import Lens.Micro ((&), (.~), (^.))
import Peculiar.Rpc qualified as Rpc
import Proto.Repcircle.V1.Board (Board)
import Proto.Repcircle.V1.Group (Groups)
import RepCircle.Server.Board (logEntry, snapshot)
import RepCircle.Server.Env (Env, Journal (..))
import RepCircle.Server.Errors (Failure)
import RepCircle.Server.Errors qualified as Errors
import RepCircle.Server.Groups (createGroup, joinGroup, resolveInvite, rotateInvite)
import RepCircle.Server.Secret (digest)
import RepCircle.Server.Watch (Hub, follow, withStream)
import Text.Read (readMaybe)

Rpc.deriveService ''Groups

Rpc.deriveService ''Board

protocolVersion :: Int
protocolVersion = 1

protocolHeader :: BS.ByteString
protocolHeader = "x-repcircle-protocol"

endpoints :: Hub -> Env -> [Rpc.Endpoint]
endpoints hub env =
  [ Rpc.endpoint
      GroupsServer
        { createGroup = \_ request -> answer =<< createGroup env request
        , joinGroup = \_ request -> answer =<< joinGroup env request
        , rotateInvite = \context request -> answer =<< rotateInvite env (bearer context) request
        , resolveInvite = \_ request -> answer =<< resolveInvite env request
        }
  , Rpc.endpoint
      BoardServer
        { watch = \context _ send -> do
            let held = bearer context
                current = answer =<< snapshot env held
            opening <- current
            admitted <-
              withStream hub (digest held) do
                follow hub (opening ^. #groupId) (digest held) (current >>= \standings -> send (defMessage & #snapshot .~ standings) >> context.flush)
            maybe (Rpc.throwRpc Rpc.ResourceExhausted "too many open boards for this member") pure admitted
        , log = \context request -> answer =<< logEntry env (bearer context) request
        }
  ]

calls :: Journal -> Maybe BS.ByteString -> Rpc.Calls
calls journal origin =
  Rpc.defaultCalls
    { Rpc.interceptor = currentClients
    , Rpc.revealErrors = False
    , Rpc.report = \caught@(SomeException failure) ->
        unless (isJust (fromException @SomeAsyncException caught)) (journal.write ("a call failed: " <> T.pack (show (typeOf failure))))
    , Rpc.cors = (\allowed -> Rpc.permissive{Rpc.origins = Rpc.OnlyOrigins [allowed]}) <$> origin
    , Rpc.receiveLimit = Just 65536
    }

currentClients :: Rpc.Interceptor
currentClients = Rpc.Interceptor \_ context continue ->
  case readMaybe . BS8.unpack =<< Rpc.lookupHeader protocolHeader context.metadata of
    Just spoken | spoken >= protocolVersion -> continue context
    _ -> Rpc.throwRpc Rpc.FailedPrecondition "A new version is available - reload"

bearer :: Rpc.Context -> T.Text
bearer context = maybe "" decodeUtf8Lenient (BS.stripPrefix "Bearer " =<< Rpc.lookupHeader "authorization" context.metadata)

answer :: Either Failure a -> IO a
answer = either (throwIO . refusal) pure

refusal :: Failure -> Rpc.RpcError
refusal failure = case Errors.code failure of
  Errors.InvalidArgument -> Rpc.rpcError Rpc.InvalidArgument "the request is not valid"
  Errors.Unauthenticated -> Rpc.rpcError Rpc.Unauthenticated "this membership is not known"
  Errors.NotFound -> Rpc.rpcError Rpc.NotFound "this invite is not known"
  Errors.AlreadyExists -> Rpc.rpcError Rpc.AlreadyExists "this token is already enrolled differently"
  Errors.PermissionDenied -> Rpc.rpcError Rpc.PermissionDenied "only the creator can rotate the invite"
  Errors.FailedPrecondition -> Rpc.rpcError Rpc.FailedPrecondition "that day is over"
  Errors.ResourceExhausted -> Rpc.rpcError Rpc.ResourceExhausted "a limit is reached"
  Errors.Internal -> Rpc.rpcError Rpc.Internal "the circle cannot be read"
