module RepCircle.Core.Validation
  ( Name
  , Nickname
  , Amount
  , Token
  , name
  , nickname
  , amount
  , token
  , nameText
  , nicknameText
  , amountValue
  , tokenText
  , minAmount
  , maxAmount
  ) where

import Data.Int (Int64)
import Data.Text qualified as T
import RepCircle.Core.Error (InputError (..))

newtype Name = Name T.Text
  deriving stock (Eq, Ord, Show)

newtype Nickname = Nickname T.Text
  deriving stock (Eq, Ord, Show)

newtype Amount = Amount Int64
  deriving stock (Eq, Ord, Show)

newtype Token = Token T.Text
  deriving stock (Eq, Ord, Show)

name :: T.Text -> Either InputError Name
name = fmap Name . bounded 40 NameLength

nickname :: T.Text -> Either InputError Nickname
nickname = fmap Nickname . bounded 24 NicknameLength

amount :: Int64 -> Either InputError Amount
amount value
  | value >= minAmount && value <= maxAmount = Right (Amount value)
  | otherwise = Left AmountOutOfRange

token :: T.Text -> Either InputError Token
token text
  | T.length text < 32 || T.length text > 128 = Left MalformedToken
  | otherwise = Right (Token text)

nameText :: Name -> T.Text
nameText (Name text) = text

nicknameText :: Nickname -> T.Text
nicknameText (Nickname text) = text

amountValue :: Amount -> Int64
amountValue (Amount value) = value

tokenText :: Token -> T.Text
tokenText (Token text) = text

minAmount :: Int64
minAmount = 1

maxAmount :: Int64
maxAmount = 1000000

bounded :: Int -> InputError -> T.Text -> Either InputError T.Text
bounded limit failure raw
  | T.null text || T.length text > limit = Left failure
  | otherwise = Right text
 where
  text = T.strip raw
