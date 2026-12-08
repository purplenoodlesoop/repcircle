{ pkgs, ... }:
{
  _module.args.pwa =
    web:
    pkgs.runCommandLocal "repcircle-web" { nativeBuildInputs = [ pkgs.jq ]; } ''
      cp -r ${web} "$out"
      chmod -R u+w "$out"
      cd "$out"
      rm -f flutter_service_worker.js
      shell="$(
        find . -type f \
          \( -path './assets/*' -o -path './icons/*' \
             -o -path './canvaskit/canvaskit.js' -o -path './canvaskit/canvaskit.wasm' \
             -o -path './canvaskit/chromium/canvaskit.js' -o -path './canvaskit/chromium/canvaskit.wasm' \
             -o -name index.html -o -name flutter_bootstrap.js -o -name flutter.js \
             -o -name main.dart.js -o -name manifest.json -o -name favicon.png \
             -o -name sqlite3.wasm -o -name drift_worker.js \) \
          -printf '/%P\n' | LC_ALL=C sort
      )"
      version="$(
        for path in $shell; do
          printf '%s ' "$path"
          sha256sum ".$path"
        done | sha256sum | cut -c1-16
      )"
      list="$(printf '/\n%s\n' "$shell" | jq -R . | jq -sc .)"
      substitute ${./sw.js} sw.js \
        --replace-fail '@cache@' "repcircle-shell-$version" \
        --replace-fail '@shell@' "$list"
    '';
}
