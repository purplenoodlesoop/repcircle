module Main (main) where

import Control.Monad (forM, forM_, unless, void)
import Data.Bifunctor (first)
import Data.ByteString.Char8 qualified as BS8
import Data.Either (isRight)
import Data.IORef (IORef, atomicModifyIORef', modifyIORef', newIORef, readIORef, writeIORef)
import Data.Int (Int64)
import Data.List (nubBy)
import Data.Map.Strict qualified as Map
import Data.ProtoLens (defMessage)
import Data.ProtoLens.Labels ()
import Data.Set qualified as Set
import Data.Text qualified as T
import Data.Time (UTCTime, addDays, addUTCTime, nominalDay)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime)
import Hedgehog
import Hedgehog.Gen qualified as Gen
import Hedgehog.Range qualified as Range
import Lens.Micro ((&), (.~), (^.))
import Proto.Repcircle.V1.Board qualified as B
import Proto.Repcircle.V1.Group qualified as G
import RepCircle.Core.Day (parseDay, renderDay)
import RepCircle.Server.Board (logEntry, snapshot)
import RepCircle.Server.Db (withDb)
import RepCircle.Server.Env (Broadcast (..), Clock (..), Env (..), Journal (..), Random (..))
import RepCircle.Server.Errors (Code (..), Failure, code)
import RepCircle.Server.Groups (createGroup, joinGroup, resolveInvite, rotateInvite)
import System.Exit (exitFailure)
import System.IO.Temp (withSystemTempDirectory)

main :: IO ()
main = do
  passed <-
    checkParallel $
      Group
        "repcircle-server"
        [ ("prop_enrolReplay", prop_enrolReplay)
        , ("prop_logOnce", prop_logOnce)
        , ("prop_isolation", prop_isolation)
        , ("prop_rotate", prop_rotate)
        , ("prop_restart", prop_restart)
        , ("prop_staleDay", prop_staleDay)
        , ("prop_resolveInvite", prop_resolveInvite)
        ]
  unless passed exitFailure

data World = World
  { dir :: FilePath
  , clock :: IORef UTCTime
  , counter :: IORef Int
  }

inWorld :: UTCTime -> (World -> IO a) -> IO a
inWorld at use =
  withSystemTempDirectory "repcircle" \dir -> do
    clock <- newIORef at
    counter <- newIORef 0
    use World{dir, clock, counter}

opened :: World -> (Env -> IO a) -> IO a
opened world use =
  withDb (world.dir <> "/repcircle.sqlite") \db ->
    use
      Env
        { db
        , clock = Clock (readIORef world.clock)
        , random = Random \size -> do
            next <- atomicModifyIORef' world.counter \n -> (n + 1, n)
            pure (BS8.pack (take size (show next <> repeat '.')))
        , journal = Journal \_ -> pure ()
        , broadcast = Broadcast \_ -> pure ()
        }

scenario :: UTCTime -> (World -> Env -> IO a) -> PropertyT IO a
scenario at use = evalIO (inWorld at \world -> opened world (use world))

coded :: Either Failure a -> Either Code a
coded = first code

create :: Env -> T.Text -> T.Text -> T.Text -> T.Text -> IO (Either Failure G.CreateGroupResponse)
create env circle nick zoneName held =
  createGroup env (defMessage & #name .~ circle & #nickname .~ nick & #timezone .~ zoneName & #token .~ held)

join :: Env -> T.Text -> T.Text -> T.Text -> IO (Either Failure G.JoinGroupResponse)
join env invite nick held =
  joinGroup env (defMessage & #invite .~ invite & #nickname .~ nick & #token .~ held)

logged :: Env -> T.Text -> B.Activity -> Int64 -> T.Text -> IO (Either Failure B.LogResponse)
logged env held activity added key =
  logEntry env held (defMessage & #activity .~ activity & #amount .~ added & #day .~ T.takeWhile (/= '/') key & #key .~ key)

ids :: G.Membership -> (T.Text, T.Text)
ids membership = (membership ^. #groupId, membership ^. #memberId)

inviteOf :: G.Membership -> T.Text
inviteOf membership = membership ^. #invite . #code

totals :: B.Snapshot -> Map.Map (B.Activity, T.Text) Int64
totals shot =
  Map.fromList
    [ ((board ^. #activity, standing ^. #memberId), standing ^. #total)
    | board <- shot ^. #leaderboards
    , standing <- board ^. #standings
    ]

memberIds :: B.Snapshot -> Set.Set T.Text
memberIds shot = Set.fromList [standing ^. #memberId | board <- shot ^. #leaderboards, standing <- board ^. #standings]

genTime :: Gen UTCTime
genTime = posixSecondsToUTCTime . fromIntegral <$> Gen.int64 (Range.linear 1700000000 2000000000)

genZone :: Gen T.Text
genZone = Gen.element ["UTC", "Europe/Berlin", "America/New_York", "Asia/Kolkata", "Pacific/Auckland"]

genName :: Gen T.Text
genName = Gen.text (Range.linear 1 20) Gen.alphaNum

genToken :: Char -> Gen T.Text
genToken role = T.cons role <$> Gen.text (Range.singleton 63) Gen.hexit

genActivity :: Gen B.Activity
genActivity = Gen.element [B.ACTIVITY_SQUATS, B.ACTIVITY_PUSHUPS, B.ACTIVITY_STEPS]

expect :: (MonadTest m, Show e) => Either e a -> m a
expect = either (\e -> annotateShow e >> failure) pure

prop_enrolReplay :: Property
prop_enrolReplay = withTests 20 $ property do
  at <- forAll genTime
  circle <- forAll genName
  nick <- forAll genName
  zoneName <- forAll genZone
  creatorToken <- forAll (genToken 'c')
  joinerToken <- forAll (genToken 'j')
  (created, again, clash, joined, rejoined, joinClash, crossed) <- scenario at \_ env -> do
    created <- create env circle nick zoneName creatorToken
    again <- create env circle nick zoneName creatorToken
    clash <- create env (circle <> "x") nick zoneName creatorToken
    let invite = either (const "") (inviteOf . (^. #membership)) again
    joined <- join env invite nick joinerToken
    rejoined <- join env invite nick joinerToken
    joinClash <- join env invite (nick <> "x") joinerToken
    crossed <- create env circle nick zoneName joinerToken
    pure (created, again, clash, joined, rejoined, joinClash, crossed)
  firstIds <- ids . (^. #membership) <$> expect created
  againIds <- ids . (^. #membership) <$> expect again
  joinedIds <- ids . (^. #membership) <$> expect joined
  rejoinedIds <- ids . (^. #membership) <$> expect rejoined
  againIds === firstIds
  rejoinedIds === joinedIds
  fst joinedIds === fst firstIds
  assert (snd joinedIds /= snd firstIds)
  (code <$> either Just (const Nothing) clash) === Just AlreadyExists
  (code <$> either Just (const Nothing) joinClash) === Just AlreadyExists
  (code <$> either Just (const Nothing) crossed) === Just AlreadyExists

prop_logOnce :: Property
prop_logOnce = withTests 20 $ property do
  at <- forAll genTime
  zoneName <- forAll genZone
  held <- forAll (genToken 'c')
  actions <- forAll (Gen.list (Range.linear 1 20) ((,,) <$> genActivity <*> Gen.int64 (Range.linear 1 1000) <*> Gen.int (Range.linear 0 5)))
  (memberId, shot) <- scenario at \_ env -> do
    created <- create env "circle" "me" zoneName held
    day <- either (const "") (^. #day) <$> snapshot env held
    forM_ actions \(activity, added, seq') -> logged env held activity added (day <> "/" <> T.pack (show seq'))
    shot <- snapshot env held
    pure (either (const "") (snd . ids . (^. #membership)) created, shot)
  final <- expect shot
  let firsts = nubBy (\(_, _, a) (_, _, b) -> a == b) actions
      expected =
        Map.fromListWith (+) ([((activity, memberId), 0) | activity <- [B.ACTIVITY_SQUATS, B.ACTIVITY_PUSHUPS, B.ACTIVITY_STEPS]] <> [((activity, memberId), added) | (activity, added, _) <- firsts])
  totals final === expected

prop_isolation :: Property
prop_isolation = withTests 20 $ property do
  at <- forAll genTime
  sizes <- forAll ((,) <$> Gen.int (Range.linear 0 3) <*> Gen.int (Range.linear 0 3))
  outcome <- scenario at \_ env -> do
    let circle tag size = do
          created <- create env tag "founder" "UTC" (tag <> T.replicate 63 "0")
          case created of
            Left problem -> pure (Left problem)
            Right response -> do
              let membership = response ^. #membership
              joined <- forM [1 .. size] \n -> join env (inviteOf membership) "friend" (tag <> T.pack (show n) <> T.replicate 62 "0")
              shot <- snapshot env (tag <> T.replicate 63 "0")
              pure ((,) (Set.fromList (snd (ids membership) : [snd (ids (r ^. #membership)) | Right r <- joined])) <$> shot)
    left <- circle "a" (fst sizes)
    right <- circle "b" (snd sizes)
    pure (left, right)
  (leftIds, leftShot) <- expect (fst outcome)
  (rightIds, rightShot) <- expect (snd outcome)
  memberIds leftShot === leftIds
  memberIds rightShot === rightIds
  Set.size leftIds === fst sizes + 1
  Set.size rightIds === snd sizes + 1

prop_rotate :: Property
prop_rotate = withTests 20 $ property do
  at <- forAll genTime
  creatorToken <- forAll (genToken 'c')
  joinerToken <- forAll (genToken 'j')
  lateToken <- forAll (genToken 'l')
  (byMember, byCreator, withOld, withNew, members) <- scenario at \_ env -> do
    created <- create env "circle" "me" "UTC" creatorToken
    let old = either (const "") (inviteOf . (^. #membership)) created
    _ <- join env old "friend" joinerToken
    byMember <- rotateInvite env joinerToken defMessage
    byCreator <- rotateInvite env creatorToken defMessage
    withOld <- join env old "late" lateToken
    withNew <- join env (either (const "") (^. #invite . #code) byCreator) "late" lateToken
    members <- fmap memberIds <$> snapshot env creatorToken
    pure (coded byMember, byCreator, coded withOld, withNew, members)
  void byMember === Left PermissionDenied
  _ <- expect byCreator
  void withOld === Left NotFound
  _ <- expect withNew
  fmap Set.size (coded members) === Right 3

prop_restart :: Property
prop_restart = withTests 20 $ property do
  at <- forAll genTime
  zoneName <- forAll genZone
  creatorToken <- forAll (genToken 'c')
  joinerToken <- forAll (genToken 'j')
  added <- forAll (Gen.int64 (Range.linear 1 1000))
  (before, after, replayed, original) <- evalIO $ inWorld at \world -> do
    (before, original) <- opened world \env -> do
      created <- create env "circle" "me" zoneName creatorToken
      _ <- join env (either (const "") (inviteOf . (^. #membership)) created) "friend" joinerToken
      day <- either (const "") (^. #day) <$> snapshot env joinerToken
      _ <- logged env joinerToken B.ACTIVITY_STEPS added (day <> "/steps/1")
      before <- snapshot env creatorToken
      pure (before, created)
    opened world \env -> do
      after <- snapshot env creatorToken
      replayed <- create env "circle" "me" zoneName creatorToken
      pure (before, after, replayed, original)
  beforeShot <- expect before
  after === Right beforeShot
  replayedIds <- ids . (^. #membership) <$> expect replayed
  originalIds <- ids . (^. #membership) <$> expect original
  replayedIds === originalIds
  assert (added `elem` Map.elems (totals beforeShot))

prop_staleDay :: Property
prop_staleDay = withTests 20 $ property do
  at <- forAll genTime
  zoneName <- forAll genZone
  held <- forAll (genToken 'c')
  offset <- forAll (Gen.filter (/= 0) (Gen.integral (Range.linear (-3) 3)))
  added <- forAll (Gen.int64 (Range.linear 1 1000))
  (skewed, retried, fresh, fromYesterday) <- scenario at \world env -> do
    _ <- create env "circle" "me" zoneName held
    day <- either (const "") (^. #day) <$> snapshot env held
    let shifted = either (const day) (renderDay . addDays offset) (parseDay day)
    skewed <- logged env held B.ACTIVITY_SQUATS added (shifted <> "/squats/1")
    _ <- logged env held B.ACTIVITY_SQUATS added (day <> "/squats/2")
    modifyIORef' world.clock (addUTCTime (2 * nominalDay))
    retried <- logged env held B.ACTIVITY_SQUATS added (day <> "/squats/2")
    fresh <- logged env held B.ACTIVITY_SQUATS added (day <> "/squats/3")
    writeIORef world.clock at
    fromYesterday <- snapshot env held
    pure (coded skewed, retried, coded fresh, fromYesterday)
  void skewed === Left FailedPrecondition
  assert (isRight retried)
  void fresh === Left FailedPrecondition
  shot <- expect fromYesterday
  Map.elems (Map.filterWithKey (\(activity, _) _ -> activity == B.ACTIVITY_SQUATS) (totals shot)) === [added]

prop_resolveInvite :: Property
prop_resolveInvite = withTests 20 $ property do
  at <- forAll genTime
  creatorToken <- forAll (genToken 'c')
  joinerToken <- forAll (genToken 'j')
  unknown <- forAll (Gen.text (Range.linear 0 40) Gen.alphaNum)
  (created, beforeRotate, afterRotate, blank, stranger, counts, written, joinerStill) <- scenario at \_ env -> do
    journalled <- newIORef (0 :: Int)
    let quiet = env{journal = Journal \_ -> modifyIORef' journalled (+ 1)}
        resolve invite = coded . fmap (^. #groupId) <$> resolveInvite quiet (defMessage & #invite .~ invite)
        count = fmap (Set.size . memberIds) <$> snapshot env creatorToken
    created <- create env "circle" "me" "UTC" creatorToken
    let old = either (const "") (inviteOf . (^. #membership)) created
    _ <- join env old "friend" joinerToken
    before <- count
    beforeRotate <- resolve old
    rotated <- rotateInvite env creatorToken defMessage
    let new = either (const "") (^. #invite . #code) rotated
    afterRotate <- (,) <$> resolve old <*> resolve new
    blank <- resolve ""
    stranger <- resolve unknown
    after <- count
    written <- readIORef journalled
    joinerStill <- isRight <$> snapshot env joinerToken
    pure (fmap (fst . ids . (^. #membership)) created, beforeRotate, afterRotate, blank, stranger, (coded before, coded after), written, joinerStill)
  owner <- expect created
  beforeRotate === Right owner
  afterRotate === (Left NotFound, Right owner)
  blank === Left NotFound
  stranger === Left NotFound
  fst counts === Right 2
  snd counts === fst counts
  written === 0
  assert joinerStill
