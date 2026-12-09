{
  pkgs,
  lib,
  config,
  proto-baseline,
  ai-haskell-linter,
  ...
}:
let
  root = lib.cleanSource ../.;

  inherit (ai-haskell-linter.packages.${pkgs.stdenv.hostPlatform.system})
    fourmolu
    fourmolu-config
    hlint
    hlint-config
    ;

  haskellSources = "backend/repcircle-core/src backend/repcircle-core/test backend/repcircle-server/src backend/repcircle-server/test backend/repcircle-server/app";

  # hlint parses with its own defaults, so it is told the language the code is
  # written in: the `common lang` stanza of the .cabal files, written a second
  # time; whatever changes there changes here.
  haskellLanguage = lib.concatMapStringsSep " " (extension: "-X${extension}") [
    "GHC2021"
    "DerivingStrategies"
    "DerivingVia"
    "DeriveAnyClass"
    "GeneralizedNewtypeDeriving"
    "LambdaCase"
    "MultiWayIf"
    "BlockArguments"
    "ViewPatterns"
    "PatternSynonyms"
    "QuasiQuotes"
    "ApplicativeDo"
    "OverloadedStrings"
    "OverloadedLabels"
    "OverloadedRecordDot"
    "DuplicateRecordFields"
    "NoFieldSelectors"
    "RecordWildCards"
    "NamedFieldPuns"
    "TypeFamilies"
    "DataKinds"
    "FunctionalDependencies"
    "UndecidableInstances"
  ];

  buf = command: ''
    export HOME="$TMPDIR"
    cd ${root}
    ${pkgs.buf}/bin/buf ${command}
    touch "$out"
  '';
in
{
  flake.output.checks = config.flake.packages // {
    buf-lint = pkgs.runCommandLocal "buf-lint" { } (buf "lint");

    buf-format = pkgs.runCommandLocal "buf-format" { } (buf "format --diff --exit-code");

    buf-breaking = pkgs.runCommandLocal "buf-breaking" { } (buf "breaking --against ${proto-baseline}");

    fmt-check = pkgs.runCommandLocal "fmt-check" { } ''
      cd ${root}
      ${pkgs.nixfmt}/bin/nixfmt --check flake.nix nix/*.nix nixos/*.nix
      LANG=C.UTF-8 ${fourmolu}/bin/fourmolu --config ${fourmolu-config} --mode check ${haskellSources}
      touch "$out"
    '';

    lint-check = pkgs.runCommandLocal "lint-check" { } ''
      cd ${root}
      ${pkgs.deadnix}/bin/deadnix --fail flake.nix nix nixos
      LANG=C.UTF-8 ${hlint}/bin/hlint --hint=${hlint-config} ${haskellLanguage} ${haskellSources}
      touch "$out"
    '';
  };
}
