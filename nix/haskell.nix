{
  pkgs,
  lib,
  config,
  peculiar-rpc,
  ...
}:
let
  # peculiar-rpc pins its HTTP stack (http2, warp, wai) for security fixes;
  # everything here builds against that same package set.
  hp = import "${peculiar-rpc}/nix/haskell-packages.nix" { inherit lib pkgs; };
  rpc = peculiar-rpc.packages.${pkgs.stdenv.hostPlatform.system};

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
    isLibrary = true;
    isExecutable = true;
    libraryHaskellDepends = with hp; [
      base
      base16-bytestring
      beam-core
      beam-migrate
      beam-sqlite
      bytestring
      containers
      cryptohash-sha256
      directory
      entropy
      filepath
      http-types
      microlens
      mime-types
      rpc.peculiar-rpc
      proto-lens
      proto-lens-runtime
      repcircle-core
      sqlite-simple
      stm
      text
      time
      wai
    ];
    executableHaskellDepends = with hp; [
      base
      text
    ];
    testHaskellDepends = with hp; [
      async
      base
      bytestring
      case-insensitive
      containers
      hedgehog
      http-client
      http-types
      microlens
      rpc.peculiar-rpc
      proto-lens
      stm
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
