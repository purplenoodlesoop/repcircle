module RepCircle.Core.Ranking
  ( Standing (..)
  , Ranked (..)
  , rank
  ) where

import Data.Int (Int64)
import Data.List (mapAccumL, sortOn)
import Data.Ord (Down (..))
import Data.Text qualified as T
import GHC.Generics (Generic)

data Standing = Standing
  { memberId :: T.Text
  , nickname :: T.Text
  , total :: Int64
  }
  deriving stock (Eq, Show, Generic)

data Ranked = Ranked
  { rank :: Int
  , standing :: Standing
  }
  deriving stock (Eq, Show, Generic)

rank :: [Standing] -> [Ranked]
rank = snd . mapAccumL place (0, Nothing) . sortOn order
 where
  order s = (Down s.total, s.nickname, s.memberId)
  place (position, previous) s =
    let here = position + 1
        ranked = case previous of
          Just above | above.standing.total == s.total -> Ranked above.rank s
          _ -> Ranked here s
     in ((here, Just ranked), ranked)
