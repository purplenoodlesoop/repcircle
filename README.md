# RepCircle

Mobile-first Flutter Web PWA for private friend groups: squats, pushups and steps, with a separate daily leaderboard for each. No signup, email, passwords, public group directory, ads or analytics. MIT licensed.

## Use it

Create a circle with a nickname and shared timezone. The creator shows a QR invitation; friends scan it with the phone camera and pick a nickname. Add counts manually. All connected members see updates through a gRPC-Web server stream, without polling. The three activities are ranked separately, with shared ranks for ties.

Install on Android from the browser's **Install app** menu, or on iPhone from Safari's **Share → Add to Home Screen**. HTTPS is required away from localhost. An offline app shell is available after the initial successful online visit; joining and saving require a connection. This is not a background pedometer or GPS tracker.

## Run the ready-made bundle

The companion Linux x86-64 archive contains a statically linked server and the compiled Flutter app. Extract it, then:

```sh
cd repcircle-linux-amd64
./repcircle
```

Open `http://127.0.0.1:8080`. Stop with Ctrl+C. Data is stored in `data/state.json` relative to that directory. Other computers or phones need an HTTPS origin and a reverse proxy; localhost QR codes only work on the same computer. Do not open `web/index.html` directly as a file.

## Build from source

Tested toolchain: Flutter 3.47.4 / Dart 3.13.3; Go 1.26.7; Python 3 for the public-shell manifest generator. Dependency lockfiles and generated protobuf bindings are included. A C compiler is needed only for Go race tests.

```sh
bash scripts/build.sh
cd server
./repcircle
```

The build uses local CanvasKit assets. No third-party requests are needed at runtime. Build tools download their normal dependencies; `SKIP_PUB=1` reuses an already prepared Flutter package cache.

## Reproducible Nix build (Linux x86-64)

```sh
nix build . --max-jobs 1 --cores 2
nix flake check --max-jobs 1 --cores 2
./result/bin/repcircle
```

The pinned flake builds the Go server and Flutter web assets from source, with fixed Go dependency and Dart package hashes. It runs the backend tests, Flutter analyzer and Flutter test. The default package contains `bin/repcircle` and `share/repcircle` (web assets). The launcher supplies the web directory; the environment variables below still control listening address, origin and persistent data. The deployment should set `DATA_FILE` to a private writable state directory.

For the full synthetic browser journey against this exact package:

```sh
REPCIRCLE_BIN="$PWD/result/bin/repcircle" WEB_DIR="$PWD/result/share/repcircle" python3 scripts/e2e.py
```

When updating Dart dependencies, regenerate the Nix lock representation with `yq . client/pubspec.lock > nix/pubspec.lock.json`. Keep both files in the same change. This flake advertises only the Linux x86-64 target actually checked; it does not install a service or publish anything.

## Test

```sh
cd server
CGO_ENABLED=1 go test -race ./... -count=1
cd ../client
flutter analyze --no-pub
flutter test --no-pub
cd ..
python3 scripts/e2e.py
```

The browser check needs Python Playwright, its Chromium browser and `zbarimg` (ZBar) on PATH. Build first. It uses a disposable database, local port 8080 and invented identities only. Under a system HTTP proxy, set `NO_PROXY=localhost,127.0.0.1` and `no_proxy` likewise.

Checks cover real gRPC-Web unary/streaming transport, private-group isolation, invitation rotation, concurrent duplicate writes, restart persistence, failed-write rollback, local midnight, stale retries after deduplication retention, separate rankings, a QR decoded from actual rendered pixels, a lost response followed by reload/retry, offline startup, reconnect, and mobile-width layouts. Browser checks use Chromium emulation, not physical iOS/Android devices. Native installation prompts and physical camera scanning still need device acceptance before a public launch.

## Architecture and privacy

- `proto/activity/v1/activity.proto`: shared protocol.
- `server/`: Go + Connect, serving Flutter assets and native gRPC-Web on the same origin. No Envoy required.
- `client/`: Flutter/Dart, generated protobuf client, QR rendering and local anonymous membership storage.
- `scripts/prepare_pwa.py`: content-versioned shell-only service worker cache. RPC responses and invitation URLs are never cached.
- Membership tokens are 256-bit random bearer capabilities. They stay in browser site storage, never URLs, and are stored only as hashes on the server. Anyone with a browser profile can use its membership. There is no account recovery or cross-device identity sync.
- QR invitations contain a separate random join capability. The URL fragment is removed before Flutter loads and is not sent in HTTP requests. It is still a transferable invitation: anyone holding it can join. Only the creator can replace it; replacement does not remove existing members.
- Groups are private to members and the server operator, not end-to-end encrypted. The database contains nicknames and activity counts in plaintext. Do not log Authorization headers, invitation bodies or request bodies at the proxy. Use encrypted, access-controlled backups if needed.
- Clearing browser data loses membership. Rejoining creates a new identity; old rows remain. There is no member removal, per-user export/delete, admin UI or recovery flow in this MVP. Avoid publishing a widely accessible service before deciding those requirements.
- Each group has one fixed IANA timezone. The board resets at its midnight; an open stream notices within 25 seconds. Day-stamped operation IDs prevent an unconfirmed entry from silently moving into the next day. Retry keeps its original ID, activity, count and day. Dismissal clears the local retry, not any activity already saved.
- Enrollment is not automatically retried: an interrupted create/join response can leave an inaccessible identity. Do not retry a create blindly after an ambiguous network failure.

## Hosting

One process only, with persistent local storage. Never run multiple replicas against the JSON file. Writes are serialized and atomically replaced; this is a small-group MVP, not a high-volume service. Caps: 100 groups, 50 members per group, 4 streams per member, 2,000 entries/member/day and 1,000,000 counts per activity/member/day. Up to seven prior calendar days of operations are retained per active member, pruned on that member's next write. Inactive records remain until operator removal.

Environment:

| Variable | Default | Meaning |
|---|---|---|
| `LISTEN_ADDR` | `127.0.0.1:8080` | HTTP binding behind a TLS reverse proxy |
| `WEB_DIR` | `../client/build/web` | Public Flutter output; bundle uses `web` via launcher |
| `DATA_FILE` | `data/state.json` | Private durable database, mode 0600 |
| `PUBLIC_ORIGIN` | derived from direct request | Exact external HTTPS origin behind a reverse proxy |

A reverse proxy must support long-lived streamed HTTP responses without buffering or a short response timeout. Serve from `/`, not a subpath. Set `PUBLIC_ORIGIN` to the exact origin, without a trailing slash. Restrict the backend listener to the proxy. `/healthz` returns HTTP 200 for process liveness, not a storage-write guarantee.

Create/join are rate-limited to 30 requests/hour per direct peer IP; forwarded IP headers are intentionally not trusted. Behind a proxy, all users can share that limit. Configure a per-client limiter at the trusted edge and revisit this deliberate small-group cap before wider use. This is not a comprehensive DDoS defense. Do not serve private database files from the web directory.

The included deployment snippets are examples, not an installed or verified host configuration. There has been no public publication, server deployment, domain change or paid resource creation.

## Regenerate bindings

Install protoc (tested 36.1), then:

```sh
go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.11
go install connectrpc.com/connect/cmd/protoc-gen-connect-go@v1.21.1
dart pub global activate protoc_plugin 25.1.0
# Put Go's bin directory and Dart pub's bin directory on PATH.
cd server
protoc -I ../proto --go_out=. --go_opt=module=repcircle.local/app \
  --connect-go_out=. --connect-go_opt=module=repcircle.local/app \
  --dart_out=grpc:../client/lib/gen ../proto/activity/v1/activity.proto
```

## License

Own source is MIT licensed, see `LICENSE`. Dependencies retain their own licenses. Flutter's built asset notices are retained in `web/assets/NOTICES.Z` in the runtime bundle. The Go module checksums and Flutter lockfile identify dependencies; `THIRD_PARTY_LICENSES.txt` contains server dependency notices.
