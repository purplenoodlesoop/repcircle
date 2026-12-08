{
  pkgs,
  lib,
  config,
  ...
}:
let
  hp = pkgs.haskellPackages;

  repcircle-core = hp.mkDerivation {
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

  repcircle-server = hp.mkDerivation {
    pname = "repcircle-server";
    version = "0.1.0.0";
    src = lib.cleanSource ../backend/repcircle-server;
    preConfigure = ''
      rm -rf gen
      mkdir -p gen/haskell
      cp -r ${config.flake.packages.proto-hs}/. gen/haskell/
    '';
    libraryHaskellDepends = with hp; [
      base
      base16-bytestring
      beam-core
      beam-migrate
      beam-sqlite
      bytestring
      containers
      cryptohash-sha256
      entropy
      microlens
      proto-lens
      proto-lens-runtime
      repcircle-core
      sqlite-simple
      text
      time
    ];
    testHaskellDepends = with hp; [
      base
      bytestring
      containers
      hedgehog
      microlens
      proto-lens
      temporary
      text
      time
    ];
    doCheck = true;
    doHaddock = false;
    enableLibraryProfiling = false;
    configureFlags = [ "--ghc-option=-Werror" ];
    license = lib.licenses.mit;
  };
in
{
  flake.packages = {
    inherit repcircle-core repcircle-server;
  };
}
