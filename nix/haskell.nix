{ pkgs, lib, ... }:
let
  hp = pkgs.haskellPackages;
in
{
  flake.packages.repcircle-core = hp.mkDerivation {
    pname = "repcircle-core";
    version = "0.1.0.0";
    src = lib.cleanSource ../backend/repcircle-core;
    libraryHaskellDepends = with hp; [
      base
      text
      time
      tz
    ];
    testHaskellDepends = with hp; [
      base
      containers
      hedgehog
      text
      time
      tz
    ];
    doCheck = true;
    doHaddock = false;
    enableLibraryProfiling = false;
    configureFlags = [ "--ghc-option=-Werror" ];
    license = lib.licenses.mit;
  };
}
