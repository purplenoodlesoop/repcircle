# RepCircle

A mobile-first Flutter Web PWA for private friend groups ("circles"): no accounts, no signup, no public directory, no ads or analytics. Members log squats, pushups and steps by hand; each activity has its own daily leaderboard, updated live.

## Behaviour

- **Create.** A person names a circle (1-40 characters), picks a nickname (1-24 characters) and the circle's IANA timezone (defaulting to the browser's). They become its first member and its creator.
- **Invite.** A member sees the circle's invite as a QR code and as a copyable link, `<origin>/#join=<invite>`. The invite is a random capability, separate from any membership. Only the creator can rotate it. Rotation invalidates the old invite and removes no member.
- **Join.** Opening an invite link (a phone camera reads the QR) asks for a nickname and joins. The app removes the fragment from the address bar before it does anything else, and never sends it in an HTTP request line.
- **Circle name.** Every member sees the circle under its name, the joiner as the creator does. A joined browser learns the name from the circle's live snapshot and stores it with the membership, so it shows after a reload and offline. Only while a circle's name has never been received does the app show `Circle <first 6 characters of the group id>`. A later snapshot carrying a different name replaces the stored one.
- **Opening a held circle's invite.** Before it shows the join form, the app resolves the opened invite to its circle (`ResolveInvite`), unless the invite equals one this browser already stores. If this browser holds that circle, the app selects it, stores the opened invite as that circle's current invite, and sends no join: a browser never becomes a second member of a circle it holds. Otherwise it shows the join form. An unknown or rotated invite is reported ("This invite is no longer valid") instead of the join form, before any nickname is asked. While the invite resolves the app shows that it is checking the invite; a transport failure is retried with backoff, and other failures are shown as for any call.
- **Membership.** Each membership is a 256-bit random bearer token. The client creates it with a CSPRNG and keeps it in browser storage, never in a URL. The server stores only its SHA-256 hash, and refuses a token shorter than 32 or longer than 128 characters with `INVALID_ARGUMENT`. Anyone holding the browser profile holds the membership. Clearing site data loses it, and joining again makes a new member. A browser can hold several circles and switch between them.
- **Log.** A member adds a positive whole count (1-1,000,000) of one activity for the circle's current day. At most 2,000 entries per member per day, and a total of at most 1,000,000 per activity per member per day.
- **Leaderboard.** One board per activity for the circle's current day, which runs midnight to midnight in the circle's timezone. Every member is listed with that day's total. Order is total descending, then nickname, then member id. Rank is competition ranking: equal totals share a rank, and the next rank skips (1, 1, 3). A new day starts from zero; earlier days are not shown.
- **Live.** Every open board receives the new standings within a second of any member's entry. A board whose stream drops reconnects by itself and says so while it is reconnecting.
- **Exactly once.** A retried or doubled log counts once, and so does a retried create or join (see Idempotency). An entry the client could not confirm stays pending and is retried. The member sees it as pending and can discard it. A pending entry is never moved to a different day: if its day has passed, the server refuses it and the client drops it with a message.
- **PWA.** The app is installable (web manifest, icons). After the first online visit, a service worker serves the app shell offline. It never caches RPC responses or invite links. Creating, joining and logging need a connection, and the app says so when offline.
- **Phone widths.** Usable from 320 px wide upward, with no horizontal scrolling.
- **Limits.** At most 100 circles per server and 50 members per circle, and 4 open streams per member. Requests past a limit are refused with `RESOURCE_EXHAUSTED`. There is no other rate limiting.

## Contract

`proto/repcircle/v1/` is the one contract. `buf lint`, `buf format` and `buf breaking` run in `nix flake check`. `buf breaking` compares against the flake input `proto-baseline` (this repository, pinned to the deployed revision, `flake = false`), which is moved forward with each deploy.

- `group.proto`: service `Groups`
  - `CreateGroup(name, nickname, timezone, token) → Membership`
  - `JoinGroup(invite, nickname, token) → Membership`
  - `RotateInvite() → Invite` (creator only)
  - `ResolveInvite(invite) → group_id`: no `authorization`, creates nothing, writes no journal line; `NOT_FOUND` for an unknown, empty or rotated invite
- `board.proto`: service `Board`
  - `Watch() → stream Snapshot`
  - `Log(activity, amount, day, key) → Snapshot`
- Each call has its own `<Call>Request` and `<Call>Response` message, as buf's STANDARD lint requires: the arguments above are the request's fields, and the response carries the result above in one field (`CreateGroupResponse.membership`, `JoinGroupResponse.membership`, `RotateInviteResponse.invite`, `ResolveInviteResponse.group_id`, each `WatchResponse.snapshot`, `LogResponse.snapshot`). Ids, tokens and invites are strings, counts are `int64`, activities are an enum, and the per-activity standings list is the message `Leaderboard`.
- `Membership` carries the group id, member id and current invite. `Snapshot` carries the group's id, name and timezone, the day (`YYYY-MM-DD`), the creator's member id, and one ranked list of standings per activity.
- Calls after enrolment carry `authorization: Bearer <token>` in metadata.
- Every call carries `x-repcircle-protocol: <n>`. The server refuses a lower `n` than its own with `FAILED_PRECONDITION`, and the app renders that as "A new version is available - reload".
- Unary calls have a 10 s deadline. `Watch` has none. The server sends a snapshot on connect, on every change, and at least every 15 s. The client treats 45 s of silence as a dead stream and reconnects with backoff (1, 2, 4, 8, then every 15 s).
- Failures are gRPC statuses: `INVALID_ARGUMENT` (bad input), `UNAUTHENTICATED` (unknown token), `NOT_FOUND` (unknown or rotated invite), `PERMISSION_DENIED` (rotate by a non-creator), `FAILED_PRECONDITION` (day not current, or protocol too old), `RESOURCE_EXHAUSTED` (limits). Transport failures (`UNAVAILABLE`, `UNKNOWN`, and `DEADLINE_EXCEEDED` on a unary call, whose answer may have been lost) are retried with backoff; all other failures are shown to the member.

### Idempotency

- Create and join are keyed by the client-made token. Repeating a create or join with a token already stored returns that same membership, if the request matches the stored one, and `ALREADY_EXISTS` if it does not. A lost response is therefore retried safely, with the same token. Because the server keeps only invite hashes, a replayed create rotates the invite and returns the new one, and a replayed join returns the invite it was sent if that is still current, else an empty one.
- `Log` carries `key = "<day>/<activity>/<seq>"`, where `seq` is the member's local count of log actions on this browser. The server stores the key with the entry, unique per member. A second `Log` with the same key returns the current snapshot and adds nothing.

## Layout

```
proto/repcircle/v1/        the contract
buf.yaml
backend/repcircle-core/    pure Haskell: validation, days by timezone, ranking, invites, limits, idempotency, typed errors
backend/repcircle-server/  IO: beam on SQLite, capabilities, peculiar-rpc handlers, static files; library + app/Main.hs
mobile/                    Flutter web PWA
nix/                       one file per concern
nixos/module.nix           the service
.github/workflows/check.yml
```

The flake is core-flake's `evalFlake`, and every operation is a task (`nix run .#tasks-help` lists them). There is no import-from-derivation: Haskell dependency lists and `mobile/pubspec.lock.json` are committed. Generated protobuf code is built by one derivation per language and never committed. `nix run .#codegen` writes it into gitignored `gen/` folders for editors. Generated freezed, drift and auto_route code is committed.

## Server

- Haskell, `GHC2021`, the `haskell` skill throughout. The core is pure and has no platform-bound dependency. The server reaches the world only through `Has*` capabilities (`Db`, `Clock`, `Random`, `Journal`, `Broadcast`).
- Storage is SQLite through beam, schema derived from records, in one file. The tables are groups, members (token hash, nickname, creator flag), invites (hash) and entries (member, day, activity, amount, key, unique (member, key)). One process only.
- gRPC, gRPC-Web and Connect are served natively by peculiar-rpc on one listener. The same listener serves the built web app at `/` and `GET /healthz`.
- Environment: `LISTEN_ADDR` (default `127.0.0.1:8080`), `PUBLIC_ORIGIN` (optional: the one other origin whose pages may call the API and read its `Grpc-Status`, `Grpc-Message` and `Grpc-Status-Details-Bin`), `DATABASE` (path of the SQLite file, required), `WEB_DIR` (required). The web app is served with `Cache-Control: no-cache`.
- A call without `x-repcircle-protocol` is refused like an older one. A closed stream frees its place in the 4-per-member limit: when a member is at the limit, the server probes their open streams and admits the new one if a closed one is found within about 2 s.
- Logs never contain a token, invite or request body.

## Client

Flutter Web, the `flutter` skill throughout: caffeine 5 stores, freezed models, feature-first layout (`enrol/`, `circle/`, `board/`), auto_route, `IList`, drift for local state (memberships, pending entries, the log sequence), ai_dart_linter with zero findings, and no comments. Generated proto messages are used as models. It talks to the server through `GrpcOrGrpcWebClientChannel.toSingleEndpoint` at the page's own origin.

## Delivery

- CI is `.github/workflows/check.yml` on GitHub-hosted runners: checkout, the pinned `cachix/install-nix-action`, `nix flake check`. Nothing else, no secrets, and no self-hosted runner, because the repository is public.
- `nixos/module.nix` (`nixosModules.default`) provides `services.repcircle.{enable, package, listenAddress, port, publicOrigin}` and runs the `repcircle` unit. The unit uses `DynamicUser`, `StateDirectory = repcircle`, the database at `/var/lib/repcircle/repcircle.sqlite`, and ordinary hardening (`ProtectSystem = strict`, `ProtectHome`, `PrivateTmp`, `PrivateDevices`, `NoNewPrivileges`, `RestrictAddressFamilies`, loopback-only `IPAddressAllow`). It has no memory, CPU or task caps. A NixOS VM test in `nix flake check` starts it, then creates, joins and logs over gRPC-Web.
- The host consumes the module as a flake input and deploys it from its own configuration. This repository holds no key, token or address of any host.
