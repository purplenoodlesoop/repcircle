module RepCircle.Core.Validation
  ( Name
  , Nickname
  , Amount
  , name
  , nickname
  , amount
  , nameText
  , nicknameText
  , amountValue
  , minAmount
  , maxAmount
  ) where

import Data.Int (Int64)
import Data.Text (Text)
import Data.Text qualified as T
import RepCircle.Core.Error (InputError (..))

newtype Name = Name Text
  deriving stock (Eq, Ord, Show)

newtype Nickname = Nickname Text
  deriving stock (Eq, Ord, Show)

newtype Amount = Amount Int64
  deriving stock (Eq, Ord, Show)

name :: Text -> Either InputError Name
name = fmap Name . bounded 40 NameLength

nickname :: Text -> Either InputError Nickname
nickname = fmap Nickname . bounded 24 NicknameLength

amount :: Int64 -> Either InputError Amount
amount value
  | value >= minAmount && value <= maxAmount = Right (Amount value)
  | otherwise = Left AmountOutOfRange

nameText :: Name -> Text
nameText (Name text) = text

nicknameText :: Nickname -> Text
nicknameText (Nickname text) = text

amountValue :: Amount -> Int64
amountValue (Amount value) = value

minAmount :: Int64
minAmount = 1

maxAmount :: Int64
maxAmount = 1000000

bounded :: Int -> InputError -> Text -> Either InputError Text
bounded limit failure raw
  | T.null text || T.length text > limit = Left failure
  | otherwise = Right text
 where
  text = T.strip raw
