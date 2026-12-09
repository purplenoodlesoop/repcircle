{ pkgs, ai-haskell-linter, ... }:
let
  reroot = ''
    set -euo pipefail
    cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
  '';

  nix = "${pkgs.nix}/bin/nix";

  inherit (ai-haskell-linter.packages.${pkgs.stdenv.hostPlatform.system}) fourmolu fourmolu-config;

  checks = names: ''
    ${reroot}
    for name in ${names}; do
      ${nix} build --no-link --print-build-logs ".#checks.${pkgs.stdenv.hostPlatform.system}.$name"
    done
  '';
in
{
  tasks = {
    codegen = {
      description = "Write the generated protobuf code into the gitignored gen/ folders, for editors";
      body = ''
        ${reroot}
        haskell="$(${nix} build --no-link --print-out-paths .#proto-hs)"
        dart="$(${nix} build --no-link --print-out-paths .#proto-dart)"
        rm -rf backend/repcircle-server/gen mobile/lib/gen
        mkdir -p backend/repcircle-server/gen/haskell mobile/lib/gen
        cp -r "$haskell"/. backend/repcircle-server/gen/haskell/
        cp -r "$dart"/. mobile/lib/gen/
        chmod -R u+w backend/repcircle-server/gen mobile/lib/gen
      '';
    };

    mobile-lock = {
      description = "Write mobile/pubspec.lock.json from mobile/pubspec.lock, after a pub get";
      body = ''
        ${reroot}
        ${pkgs.yq-go}/bin/yq -o=json mobile/pubspec.lock > mobile/pubspec.lock.json
      '';
    };

    fmt = {
      description = "Format the Nix, the Haskell and the contract in place";
      body = ''
        ${reroot}
        ${pkgs.nixfmt}/bin/nixfmt flake.nix nix/*.nix nixos/*.nix
        ${pkgs.buf}/bin/buf format --write
        LANG=C.UTF-8 ${fourmolu}/bin/fourmolu --config ${fourmolu-config} --mode inplace backend/repcircle-core/src backend/repcircle-core/test backend/repcircle-server/src backend/repcircle-server/test backend/repcircle-server/app
      '';
    };

    fmt-check = {
      description = "Check that the Nix, the Haskell and the contract are formatted";
      body = checks "fmt-check buf-format";
    };

    lint-check = {
      description = "Lint the Nix, the Haskell and the contract, and check the contract against the baseline";
      body = checks "lint-check buf-lint buf-breaking";
    };

    check = {
      description = "Run everything the gate runs";
      body = ''
        ${reroot}
        ${nix} flake check --print-build-logs
      '';
    };
  };

  flake.shell = [
    pkgs.buf
    pkgs.git
    pkgs.nixfmt
    pkgs.protobuf
  ];
}
