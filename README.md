# RepCircle

A mobile-first Flutter Web PWA for private friend groups ("circles"): no accounts, no signup, no public directory, no ads or analytics. Members log squats, pushups and steps by hand; each activity has its own daily leaderboard, updated live. MIT licensed.

`SPEC.md` describes the product and how it is built. The repository is being rebuilt to it in parts: the contract, the flake and CI are in place; the server, the app and the NixOS module follow.

## Layout

```
proto/repcircle/v1/        the contract: group.proto (Groups), board.proto (Board)
buf.yaml                   buf lint, format and breaking rules
backend/repcircle-core/    pure Haskell core
backend/repcircle-server/  the server: SQLite through beam, gRPC, gRPC-Web and Connect on one listener
mobile/                    Flutter web PWA
nix/                       one file per concern, merged by flake.nix
nixos/module.nix           the service
.github/workflows/check.yml
```

Storage is one SQLite file, used by one server process.

## Tasks

Every operation is a flake task, run as `nix run .#<task>` or by name inside `nix develop` (or direnv, through `.envrc`). `nix run .#tasks-help` lists them.

| Task | What it does |
|---|---|
| `check` | Runs `nix flake check`, the whole gate |
| `fmt` | Formats the Nix and the contract in place |
| `fmt-check` | Checks that the Nix and the contract are formatted |
| `lint-check` | Lints the Nix and the contract, and checks the contract against the baseline |
| `codegen` | Writes the generated protobuf code into the gitignored `gen/` folders, for editors |

## Contract

`proto/repcircle/v1/` is the one contract for the server and the app. `nix flake check` runs `buf lint`, `buf format` and `buf breaking`; `buf breaking` compares against the flake input `proto-baseline`, this repository pinned to an earlier revision, which moves forward with each release.

Generated code is never committed. `nix build .#proto-hs` builds the proto-lens Haskell modules and `nix build .#proto-dart` the Dart messages and gRPC clients.

## CI

`.github/workflows/check.yml` runs `nix flake check` on GitHub-hosted runners for every push and pull request. It uses no secrets.

## License

Own source is MIT licensed, see `LICENSE`. Dependencies retain their own licenses.
