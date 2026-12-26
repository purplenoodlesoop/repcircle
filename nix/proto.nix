{
  pkgs,
  lib,
  protoc-gen-dart-adt,
  ...
}:
let
  hp = pkgs.haskellPackages;

  protoSrc = lib.cleanSource ../proto;

  protoFiles = lib.concatMapStringsSep " " (name: "repcircle/v1/${name}.proto") [
    "group"
    "board"
  ];
in
{
  flake.packages = {
    proto-hs = pkgs.runCommand "repcircle-proto-hs" { } ''
      mkdir -p "$out"
      ${pkgs.protobuf}/bin/protoc \
        --plugin=protoc-gen-haskell=${hp.proto-lens-protoc}/bin/proto-lens-protoc \
        --haskell_out="$out" \
        -I ${protoSrc} \
        ${protoFiles}
    '';

    proto-dart = pkgs.runCommand "repcircle-proto-dart" { } ''
      mkdir -p "$out"
      ${pkgs.protobuf}/bin/protoc \
        --plugin=protoc-gen-dart=${
          protoc-gen-dart-adt.packages.${pkgs.stdenv.hostPlatform.system}.default
        }/bin/protoc-gen-dart \
        --dart_out=grpc:"$out" \
        -I ${protoSrc} \
        ${protoFiles}
    '';
  };
}
