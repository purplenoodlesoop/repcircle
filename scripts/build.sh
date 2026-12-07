#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
(cd client
 if [[ "${SKIP_PUB:-0}" != 1 ]]; then flutter pub get; fi
 flutter build web --release --no-pub --no-web-resources-cdn --pwa-strategy=none)
python3 scripts/prepare_pwa.py
(cd server; CGO_ENABLED=0 go build -trimpath -o repcircle .)
