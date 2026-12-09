import "package:caffeine/caffeine.dart";
import "package:grpc/grpc_or_grpcweb.dart";
import "package:repcircle/gen/repcircle/v1/group.pbgrpc.dart";

abstract interface class CircleApi {
  Future<Membership> create(CreateGroupRequest request);

  Future<Membership> join(JoinGroupRequest request);

  Future<Invite> rotate(String token);

  Future<String> resolve(String invite);
}

final class Calls {
  const Calls();

  static const protocol = "1";

  static const deadline = Duration(seconds: 10);

  CallOptions get anonymous => CallOptions(
    timeout: deadline,
    metadata: const {"x-repcircle-protocol": protocol},
  );

  CallOptions as(String token) => CallOptions(
    timeout: deadline,
    metadata: {
      "x-repcircle-protocol": protocol,
      "authorization": "Bearer $token",
    },
  );

  CallOptions streaming(String token) => CallOptions(
    metadata: {
      "x-repcircle-protocol": protocol,
      "authorization": "Bearer $token",
    },
  );
}

final class GrpcCircleApi implements CircleApi {
  const GrpcCircleApi(this.client);

  final GroupsClient client;

  static const _calls = Calls();

  @override
  Future<Membership> create(CreateGroupRequest request) async =>
      (await client.createGroup(request, options: _calls.anonymous)).membership;

  @override
  Future<Membership> join(JoinGroupRequest request) async =>
      (await client.joinGroup(request, options: _calls.anonymous)).membership;

  @override
  Future<Invite> rotate(String token) async => (await client.rotateInvite(
    RotateInviteRequest(),
    options: _calls.as(token),
  )).invite;

  @override
  Future<String> resolve(String invite) async => (await client.resolveInvite(
    ResolveInviteRequest(invite: invite),
    options: _calls.anonymous,
  )).groupId;
}

final channel = Store<GrpcOrGrpcWebClientChannel>.accum((ctx) {
  final page = Uri.base;
  final created = GrpcOrGrpcWebClientChannel.toSingleEndpoint(
    host: page.host,
    port: page.port,
    transportSecure: page.scheme == "https",
  );
  ctx.on(ctx.dispose, (_) async* {
    await created.shutdown();
  });
  return created;
}, debugLabel: "channel");

final circleApi = Store<CircleApi>.derive(
  (s) => GrpcCircleApi(GroupsClient(channel(s))),
  debugLabel: "circleApi",
);
