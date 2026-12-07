{
  pkgs,
  lib,
  config,
  pwa,
  ...
}:
let
  root = ../mobile;

  sqlite3Wasm = pkgs.fetchurl {
    url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.3/sqlite3.wasm";
    hash = "sha256-50UXgOeMVv+GT+kxeg+81q6y6N4766f179ljIC9+w9k=";
  };

  driftWorker = pkgs.fetchurl {
    url = "https://github.com/simolus3/drift/releases/download/drift-2.35.4/drift_worker.js";
    hash = "sha256-SMlQzY47w83bNIFshg4ii+iDK+8HopfCfpkHwFf/gWI=";
  };

  web = pkgs.flutter.buildFlutterApplication {
    pname = "repcircle-mobile";
    version = "1.0.0";
    src = lib.fileset.toSource {
      inherit root;
      fileset = lib.fileset.unions [
        (root + "/lib")
        (root + "/test")
        (root + "/web")
        (root + "/pubspec.yaml")
        (root + "/pubspec.lock")
        (root + "/analysis_options.yaml")
        (root + "/build.yaml")
      ];
    };
    pubspecLock = lib.importJSON (root + "/pubspec.lock.json");
    targetFlutterPlatform = "web";
    flutterBuildFlags = [ "--no-web-resources-cdn" ];
    postPatch = ''
      rm -rf lib/gen
      mkdir -p lib/gen
      cp -r ${config.flake.packages.proto-dart}/. lib/gen/
      chmod -R u+w lib/gen
      cp ${sqlite3Wasm} web/sqlite3.wasm
      cp ${driftWorker} web/drift_worker.js
    '';
    doCheck = true;
    checkPhase = ''
      runHook preCheck
      dart analyze --fatal-infos --fatal-warnings
      find lib test -name '*.dart' -not -path 'lib/gen/*' \
        -not -name '*.g.dart' -not -name '*.freezed.dart' -not -name '*.gr.dart' \
        -print0 | xargs -0 dart format --output=none --set-exit-if-changed
      LD_LIBRARY_PATH=${lib.getLib pkgs.sqlite}/lib flutter test --no-pub
      runHook postCheck
    '';
    meta.license = lib.licenses.mit;
  };
in
{
  flake.packages.mobile = pwa web;
}
