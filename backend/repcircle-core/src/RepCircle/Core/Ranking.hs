module RepCircle.Core.Ranking
  ( Standing (..)
  , Ranked (..)
  , rank
  ) where

import Data.Int (Int64)
import Data.List (sortOn)
import Data.Ord (Down (..))
import Data.Text (Text)
import GHC.Generics (Generic)

data Standing = Standing
  { memberId :: Text
  , nickname :: Text
  , total :: Int64
  }
  deriving stock (Eq, Show, Generic)

data Ranked = Ranked
  { rank :: Int
  , standing :: Standing
  }
  deriving stock (Eq, Show, Generic)

rank :: [Standing] -> [Ranked]
rank = reverse . foldl' place [] . zip [1 ..] . sortOn order
 where
  order s = (Down s.total, s.nickname, s.memberId)
  place ranked (position, s) = case ranked of
    previous : _ | previous.standing.total == s.total -> Ranked previous.rank s : ranked
    _ -> Ranked position s : ranked
