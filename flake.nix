{
  description = "RepCircle: private daily fitness leaderboards for friends";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    core-flake = {
      url = "github:purplenoodlesoop/core-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The contract as last deployed; buf breaking compares against it.
    proto-baseline = {
      url = "github:purplenoodlesoop/repcircle/956918ca7dcb4a37094cde7fb5c84bec6d888cca";
      flake = false;
    };
  };

  outputs =
    { core-flake, proto-baseline, ... }:
    with core-flake;
    lib.evalFlake {
      specialArgs = { inherit proto-baseline; };
      perSystem.imports = with nixosModules; [
        tasks
        ./nix/proto.nix
        ./nix/pwa.nix
        ./nix/mobile.nix
        ./nix/checks.nix
        ./nix/tasks.nix
      ];
    };
}
