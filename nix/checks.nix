{
  pkgs,
  lib,
  config,
  proto-baseline,
  ...
}:
let
  root = lib.cleanSource ../.;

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
      ${pkgs.nixfmt}/bin/nixfmt --check flake.nix nix/*.nix
      touch "$out"
    '';

    lint-check = pkgs.runCommandLocal "lint-check" { } ''
      cd ${root}
      ${pkgs.deadnix}/bin/deadnix --fail flake.nix nix
      touch "$out"
    '';
  };
}
