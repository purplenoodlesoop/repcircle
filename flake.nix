{
  description = "RepCircle: private daily fitness leaderboards for friends";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/79b6d20e55596f80baa35cda2a334da8a1fbf1ea";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      inherit (pkgs) lib;
      server = pkgs.buildGoModule {
        pname = "repcircle-server";
        version = "1.0.0";
        src = lib.fileset.toSource {
          root = ./server;
          fileset = lib.fileset.unions [
            ./server/main.go ./server/main_test.go ./server/gen
            ./server/go.mod ./server/go.sum
          ];
        };
        vendorHash = "sha256-ojPS3lZm1l7TAbwQZV93lrHh7zOlndqXsF4cAbhmhUI=";
        subPackages = [ "." ];
        env.CGO_ENABLED = 0;
        checkFlags = [ "-parallel=2" ];
        postInstall = ''mv "$out/bin/app" "$out/bin/repcircle"'';
        meta.license = lib.licenses.mit;
      };
      web = pkgs.flutter.buildFlutterApplication {
        pname = "repcircle-web";
        version = "1.0.0";
        src = lib.fileset.toSource {
          root = ./.;
          fileset = lib.fileset.unions [
            ./client/lib ./client/test ./client/web
            ./client/pubspec.yaml ./client/pubspec.lock ./client/analysis_options.yaml
            ./scripts/prepare_pwa.py
          ];
        };
        sourceRoot = "source/client";
        pubspecLock = lib.importJSON ./nix/pubspec.lock.json;
        targetFlutterPlatform = "web";
        flutterBuildFlags = [ "--no-web-resources-cdn" "--pwa-strategy=none" ];
        nativeBuildInputs = [ pkgs.python3 ];
        postBuild = ''python3 ../scripts/prepare_pwa.py'';
        doCheck = true;
        checkPhase = ''
          runHook preCheck
          flutter analyze --no-pub
          flutter test --no-pub --concurrency=2
          runHook postCheck
        '';
        meta.license = lib.licenses.mit;
      };
      repcircle = pkgs.runCommand "repcircle-1.0.0" {
        nativeBuildInputs = [ pkgs.makeWrapper ];
        meta = { license = lib.licenses.mit; mainProgram = "repcircle"; };
      } ''
        mkdir -p "$out/bin" "$out/share"
        ln -s ${web} "$out/share/repcircle"
        makeWrapper ${server}/bin/repcircle "$out/bin/repcircle" \
          --set-default WEB_DIR "$out/share/repcircle"
      '';
    in {
      packages.${system} = { inherit server web repcircle; default = repcircle; };
      apps.${system}.default = { type = "app"; program = "${repcircle}/bin/repcircle"; };
      checks.${system} = { inherit server web; };
    };
}
