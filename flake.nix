{
  description = "RepCircle: private daily fitness leaderboards for friends";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    core-flake = {
      url = "github:purplenoodlesoop/core-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The shared hlint ruleset and fourmolu configuration, with the tools that
    # read them, so the rules live in one place for every Haskell project.
    ai-haskell-linter = {
      url = "github:purplenoodlesoop/ai_haskell_linter";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.core-flake.follows = "core-flake";
    };
    # gRPC, gRPC-Web and Connect for the server, with the HTTP package set it
    # is built against.
    peculiar-rpc = {
      url = "github:peculiar-systems/peculiar-rpc/v0.3.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.core-flake.follows = "core-flake";
      inputs.ai-haskell-linter.follows = "ai-haskell-linter";
    };
    # The contract as last deployed; buf breaking compares against it.
    proto-baseline = {
      url = "github:purplenoodlesoop/repcircle/9448b0cf339bc3854c84dfd277c5762c30db5a8a";
      flake = false;
    };
    # Oneofs as sealed classes, enums as Dart enums. Follows nothing: its patch
    # is tested with its own pins.
    protoc-gen-dart-adt.url = "github:purplenoodlesoop/protoc-gen-dart-adt";
  };

  outputs =
    {
      self,
      core-flake,
      proto-baseline,
      ai-haskell-linter,
      peculiar-rpc,
      protoc-gen-dart-adt,
      ...
    }:
    with core-flake;
    lib.evalFlake {
      specialArgs = {
        inherit
          protoc-gen-dart-adt
          proto-baseline
          ai-haskell-linter
          peculiar-rpc
          ;
      };
      perSystem.imports = with nixosModules; [
        tasks
        ./nix/haskell.nix
        ./nix/proto.nix
        ./nix/pwa.nix
        ./nix/mobile.nix
        ./nix/package.nix
        ./nix/module-test.nix
        ./nix/checks.nix
        ./nix/tasks.nix
      ];
      topLevel.nixosModules = rec {
        repcircle = import ./nixos/module.nix (system: self.packages.${system});
        default = repcircle;
      };
    };
}
