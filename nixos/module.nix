packagesFor:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkEnableOption
    mkOption
    mkIf
    types
    hasInfix
    optionalAttrs
    ;

  cfg = config.services.repcircle;

  host = if hasInfix ":" cfg.listenAddress then "[${cfg.listenAddress}]" else cfg.listenAddress;
in
{
  options.services.repcircle = {
    enable = mkEnableOption "RepCircle, private daily fitness leaderboards for friends";

    package = mkOption {
      type = types.package;
      default = (packagesFor pkgs.stdenv.hostPlatform.system).default;
      defaultText = lib.literalExpression "repcircle.packages.\${system}.default";
      description = "The RepCircle package: the server, with the web app it serves under share/repcircle/web.";
    };

    listenAddress = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = "Address the server listens on, for gRPC, gRPC-Web, Connect, the web app and /healthz.";
    };

    port = mkOption {
      type = types.port;
      default = 8080;
      description = "Port the server listens on.";
    };

    publicOrigin = mkOption {
      type = types.nullOr types.str;
      default = null;
      example = "https://repcircle.example.org";
      description = "The one other origin whose pages may call the API and read its gRPC status headers; null allows only the server's own origin.";
    };
  };

  config = mkIf cfg.enable {
    systemd.services.repcircle = {
      description = "RepCircle";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      environment = {
        LISTEN_ADDR = "${host}:${toString cfg.port}";
        DATABASE = "/var/lib/repcircle/repcircle.sqlite";
        WEB_DIR = "${cfg.package}/share/repcircle/web";
      }
      // optionalAttrs (cfg.publicOrigin != null) { PUBLIC_ORIGIN = cfg.publicOrigin; };

      serviceConfig = {
        ExecStart = lib.getExe cfg.package;
        Restart = "on-failure";
        DynamicUser = true;
        StateDirectory = "repcircle";
        StateDirectoryMode = "0700";
        UMask = "0077";
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        PrivateDevices = true;
        NoNewPrivileges = true;
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        # The server is reached through the host's own reverse proxy, never
        # directly, so it talks to loopback only.
        IPAddressAllow = "localhost";
        IPAddressDeny = "any";
      };
    };
  };
}
