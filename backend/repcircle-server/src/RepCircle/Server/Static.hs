module RepCircle.Server.Static
  ( site
  ) where

import Data.Text qualified as T
import Network.HTTP.Types (hCacheControl, hContentType, methodGet, methodHead, status200, status404, status405)
import Network.Mime (defaultMimeLookup)
import Network.Wai (Application, pathInfo, requestMethod, responseFile, responseLBS)
import System.Directory (doesFileExist)
import System.FilePath (joinPath, takeFileName, (</>))

{- | The built web app under the given directory, and @GET /healthz@. Every
file is revalidated on each load, so a new release replaces the app shell
at once.
-}
site :: FilePath -> Application
site root request respond
  | requestMethod request `notElem` [methodGet, methodHead] = respond (plain status405 "method not allowed")
  | pathInfo request == ["healthz"] = respond (plain status200 "ok")
  | Just segments <- inside (filter (not . T.null) (pathInfo request)) = do
      let path = root </> joinPath (fmap T.unpack segments)
      present <- doesFileExist path
      respond
        if present
          then
            responseFile
              status200
              [(hContentType, defaultMimeLookup (T.pack (takeFileName path))), (hCacheControl, "no-cache"), ("x-content-type-options", "nosniff")]
              path
              Nothing
          else plain status404 "not found"
  | otherwise = respond (plain status404 "not found")
 where
  plain status = responseLBS status [(hContentType, "text/plain; charset=utf-8"), (hCacheControl, "no-cache")]

{- | The path's segments when it names a file inside the root: no dot files,
no climbing out, and the index for the root itself.
-}
inside :: [T.Text] -> Maybe [T.Text]
inside = \case
  [] -> Just ["index.html"]
  segments
    | all safe segments -> Just segments
    | otherwise -> Nothing
 where
  safe segment = not ("." `T.isPrefixOf` segment) && T.all (`notElem` ['/', '\\', '\0']) segment
