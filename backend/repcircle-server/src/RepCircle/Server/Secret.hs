module RepCircle.Server.Secret
  ( digest
  , fingerprint
  , fresh
  ) where

import Crypto.Hash.SHA256 qualified as SHA256
import Data.ByteString (ByteString)
import Data.ByteString.Base16 qualified as Base16
import Data.ProtoLens (Message, encodeMessage)
import Data.Text qualified as T
import Data.Text.Encoding (decodeLatin1, encodeUtf8)
import RepCircle.Server.Env (HasRandom (..), Random (..))

digest :: T.Text -> T.Text
digest = hex . SHA256.hash . encodeUtf8

fingerprint :: (Message msg) => msg -> T.Text
fingerprint = hex . SHA256.hash . encodeMessage

fresh :: (HasRandom env) => env -> Int -> IO T.Text
fresh env size = hex <$> (getRandom env).bytes size

hex :: ByteString -> T.Text
hex = decodeLatin1 . Base16.encode
