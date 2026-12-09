{ pkgs, config, ... }:
let
  inherit (config.flake.packages) repcircle-server mobile;

  repcircle =
    pkgs.runCommandLocal "repcircle"
      {
        nativeBuildInputs = [ pkgs.makeWrapper ];
        meta.mainProgram = "repcircle-server";
      }
      ''
        mkdir -p "$out/share/repcircle"
        ln -s ${mobile} "$out/share/repcircle/web"
        makeWrapper ${repcircle-server}/bin/repcircle-server "$out/bin/repcircle-server" \
          --set-default WEB_DIR "$out/share/repcircle/web"
      '';
in
{
  flake.packages = {
    inherit repcircle;
    default = repcircle;
  };
}
