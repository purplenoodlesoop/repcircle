{
  pkgs,
  lib,
  config,
  ...
}:
let
  # Calls go through protoc against the contract itself, so the test speaks
  # the same wire format as the app without a second copy of the messages.
  rpc =
    pkgs.writers.writePython3Bin "rpc"
      {
        flakeIgnore = [ "E501" ];
      }
      ''
        import struct
        import subprocess
        import sys
        import urllib.request

        service, method, token, text = sys.argv[1:]
        source = {"Groups": "repcircle/v1/group.proto", "Board": "repcircle/v1/board.proto"}[service]


        def protoc(mode, message, data):
            return subprocess.run(
                ["${pkgs.protobuf}/bin/protoc", f"--{mode}=repcircle.v1.{method}{message}", "-I", "${../proto}", source],
                input=data, capture_output=True, check=True).stdout


        body = protoc("encode", "Request", text.encode())
        headers = {"content-type": "application/grpc-web+proto", "x-grpc-web": "1", "x-repcircle-protocol": "1"}
        if token:
            headers["authorization"] = f"Bearer {token}"
        request = urllib.request.Request(
            f"http://127.0.0.1:8080/repcircle.v1.{service}/{method}",
            data=b"\x00" + struct.pack(">I", len(body)) + body, headers=headers)
        with urllib.request.urlopen(request, timeout=10) as response:
            prefix = response.read(5)
            if len(prefix) < 5:
                sys.exit(f"no message: grpc-status {response.headers.get('grpc-status')} {response.headers.get('grpc-message')}")
            flags, length = struct.unpack(">BI", prefix)
            payload = response.read(length)
            if flags & 0x80:
                sys.exit(f"trailers only: {payload.decode()}")
            sys.stdout.write(protoc("decode", "Response", payload).decode())
      '';
in
{
  flake.output.checks = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    module-vm = pkgs.testers.runNixOSTest {
      name = "repcircle-module";
      nodes.machine = {
        imports = [ (import ../nixos/module.nix (_: config.flake.packages)) ];
        services.repcircle.enable = true;
        environment.systemPackages = [
          rpc
          pkgs.curl
        ];
      };
      testScript = ''
        import re

        ann = "a" * 64
        bob = "b" * 64


        def rpc(service, method, token, text):
            return machine.succeed(f"rpc {service} {method} '{token}' '{text}'")


        def field(pattern, text):
            found = re.search(pattern, text)
            assert found, text
            return found.group(1)


        def assert_logged():
            snapshot = rpc("Board", "Watch", ann, "")
            assert re.search(r'nickname: "bob"\s+total: 42\b', snapshot), snapshot
            assert 'nickname: "ann"' in snapshot, snapshot


        machine.wait_for_unit("repcircle.service")
        machine.wait_until_succeeds("curl -sf http://127.0.0.1:8080/healthz")
        machine.succeed("curl -sf http://127.0.0.1:8080/ | grep -q flutter_bootstrap.js")

        created = rpc("Groups", "CreateGroup", "", f'name: "Gym" nickname: "ann" timezone: "UTC" token: "{ann}"')
        invite = field(r'code: "([^"]+)"', created)
        rpc("Groups", "JoinGroup", "", f'invite: "{invite}" nickname: "bob" token: "{bob}"')
        day = field(r'day: "([^"]+)"', rpc("Board", "Watch", bob, ""))
        rpc("Board", "Log", bob, f'activity: ACTIVITY_PUSHUPS amount: 42 day: "{day}" key: "{day}/pushups/1"')
        assert_logged()

        machine.succeed("test -f /var/lib/repcircle/repcircle.sqlite")
        machine.systemctl("restart repcircle.service")
        machine.wait_for_unit("repcircle.service")
        machine.wait_until_succeeds("curl -sf http://127.0.0.1:8080/healthz")
        assert_logged()
      '';
    };
  };
}
