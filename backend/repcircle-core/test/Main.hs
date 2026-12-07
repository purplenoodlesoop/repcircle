module Main (main) where

import Control.Monad (unless)
import Data.Either (isRight)
import Data.Foldable (foldlM)
import Data.Int (Int64)
import Data.List (sortOn)
import Data.Map.Strict qualified as Map
import Data.Ord (Down (..))
import Data.Set qualified as Set
import Data.Text qualified as T
import Data.Text.Encoding (encodeUtf8)
import Data.Time (LocalTime (..), UTCTime (..), addDays, addUTCTime, fromGregorian, midnight)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime)
import Data.Time.Zones (localTimeToUTCTZ)
import Data.Time.Zones.All (tzByName)
import Hedgehog
import Hedgehog.Gen qualified as Gen
import Hedgehog.Range qualified as Range
import RepCircle.Core.Day (dayOf, zone, zoneName)
import RepCircle.Core.Error (LimitError (..), LogError)
import RepCircle.Core.Limits (Usage (..), admitCircle, admitEntry, admitMember, admitStream)
import RepCircle.Core.LogKey (LogDecision (..), decideLog)
import RepCircle.Core.Ranking (Ranked (..), Standing (..), rank)
import RepCircle.Core.Validation (Amount, amount, amountValue, name, nickname)
import System.Exit (exitFailure)

main :: IO ()
main = do
  passed <-
    checkParallel $
      Group
        "repcircle-core"
        [ ("prop_ranking", prop_ranking)
        , ("prop_dayBoundary", prop_dayBoundary)
        , ("prop_logKeyOnce", prop_logKeyOnce)
        , ("prop_limits", prop_limits)
        , ("prop_validation", prop_validation)
        ]
  unless passed exitFailure

prop_ranking :: Property
prop_ranking = property do
  ids <- forAll (Gen.set (Range.linear 0 30) (Gen.text (Range.singleton 4) Gen.alphaNum))
  standings <- forAll (traverse standing (Set.toList ids))
  let ranked = rank standings
      ordered = fmap (.standing) ranked
      totals = fmap (.total) standings
  ordered === sortOn (\s -> (Down s.total, s.nickname, s.memberId)) standings
  fmap (.rank) ranked === fmap (\s -> 1 + length (filter (> s.total) totals)) ordered
 where
  standing memberId = Standing memberId <$> Gen.element ["ann", "bob", "cy"] <*> Gen.int64 (Range.linear 0 5)

prop_dayBoundary :: Property
prop_dayBoundary = property do
  zoneLabel <- forAll (Gen.element zones)
  instant <- forAll (Gen.choice [anyInstant, dstDayInstant])
  tz <- evalMaybe (tzByName (encodeUtf8 zoneLabel))
  z <- evalEither (zone zoneLabel)
  zoneName z === zoneLabel
  let day = dayOf z instant
      start = localTimeToUTCTZ tz (LocalTime day midnight)
      next = localTimeToUTCTZ tz (LocalTime (addDays 1 day) midnight)
  assert (start <= instant && instant < next)
  dayOf z start === day
  dayOf z (addUTCTime (-1) next) === day
  dayOf z next === addDays 1 day
 where
  zones = ["UTC", "America/New_York", "Europe/Berlin", "Australia/Lord_Howe", "Asia/Kolkata", "Pacific/Chatham"]
  anyInstant = seconds <$> Gen.int64 (Range.linear 946684800 2240524800)
  dstDayInstant = do
    day <- Gen.element dstDays
    offset <- Gen.int64 (Range.linear (-86400) (2 * 86400))
    pure (addUTCTime (fromIntegral offset) (UTCTime day 0))
  dstDays = [fromGregorian 2026 3 8, fromGregorian 2026 11 1, fromGregorian 2026 3 29, fromGregorian 2026 10 25, fromGregorian 2026 4 5, fromGregorian 2026 10 4]

prop_logKeyOnce :: Property
prop_logKeyOnce = property do
  requests <- forAll (Gen.list (Range.linear 0 50) request)
  logs <- traverse (traverse (evalEither . amount)) requests
  once <- evalEither (foldlM step Map.empty logs)
  twice <- evalEither (foldlM step once logs)
  twice === once
  Map.keysSet once === Set.fromList (fmap fst requests)
 where
  request = (,) <$> Gen.element ["k1", "k2", "k3", "k4"] <*> Gen.int64 (Range.linear 1 1000)
  today = fromGregorian 2026 12 8
  total = sum . Map.elems
  step :: Map.Map T.Text Int64 -> (T.Text, Amount) -> Either LogError (Map.Map T.Text Int64)
  step logged (key, added) = do
    decision <- decideLog (Map.member key logged) today today (Usage (Map.size logged) (total logged)) added
    pure case decision of
      AlreadyLogged -> logged
      Add -> Map.insert key (amountValue added) logged

prop_limits :: Property
prop_limits = property do
  count <- forAll (Gen.int (Range.linear 0 120))
  admitCircle count === refusedFrom 100 TooManyCircles count
  admitMember count === refusedFrom 50 TooManyMembers count
  admitStream count === refusedFrom 4 TooManyStreams count
  entries <- forAll (Gen.int (Range.linear 1990 2010))
  total <- forAll (Gen.int64 (Range.linear 990000 1000000))
  value <- forAll (Gen.int64 (Range.linear 1 20000))
  added <- evalEither (amount value)
  admitEntry (Usage entries total) added
    === if
      | entries >= 2000 -> Left TooManyEntries
      | total + value > 1000000 -> Left DayTotalExceeded
      | otherwise -> Right ()
  admitMember 50 === Left TooManyMembers
  admitEntry (Usage 2000 0) added === Left TooManyEntries
 where
  refusedFrom limit refusal n = if n < limit then Right () else Left refusal

prop_validation :: Property
prop_validation = property do
  size <- forAll (Gen.int (Range.linear 0 60))
  text <- forAll (Gen.text (Range.singleton size) Gen.alphaNum)
  padding <- forAll (Gen.text (Range.linear 0 3) (pure ' '))
  isRight (name (padding <> text <> padding)) === (size >= 1 && size <= 40)
  isRight (nickname (padding <> text)) === (size >= 1 && size <= 24)
  value <- forAll (Gen.int64 (Range.linear (-10) 2000000))
  isRight (amount value) === (value >= 1 && value <= 1000000)
  (candidate, known) <- forAll (Gen.element [("Europe/Berlin", True), ("America/New_York", True), ("Mars/Olympus", False), ("", False), ("Europe/Berlin ", False)])
  isRight (zone candidate) === known

seconds :: Int64 -> UTCTime
seconds = posixSecondsToUTCTime . fromIntegral
