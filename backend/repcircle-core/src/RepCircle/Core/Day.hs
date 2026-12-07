module RepCircle.Core.Day
  ( Zone
  , zone
  , zoneName
  , dayOf
  , renderDay
  , parseDay
  ) where

import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding (encodeUtf8)
import Data.Time (Day, LocalTime (..), UTCTime)
import Data.Time.Format.ISO8601 (iso8601ParseM, iso8601Show)
import Data.Time.Zones (TZ, utcToLocalTimeTZ)
import Data.Time.Zones.All (tzByName)
import RepCircle.Core.Error (InputError (..))

data Zone = Zone
  { name :: Text
  , tz :: TZ
  }
  deriving stock (Eq, Show)

zone :: Text -> Either InputError Zone
zone label = maybe (Left UnknownTimezone) (Right . Zone label) (tzByName (encodeUtf8 label))

zoneName :: Zone -> Text
zoneName z = z.name

dayOf :: Zone -> UTCTime -> Day
dayOf z = localDay . utcToLocalTimeTZ z.tz

renderDay :: Day -> Text
renderDay = T.pack . iso8601Show

parseDay :: Text -> Either InputError Day
parseDay = maybe (Left MalformedDay) Right . iso8601ParseM . T.unpack
