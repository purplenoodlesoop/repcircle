import "package:caffeine/caffeine.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/gen/repcircle/v1/board.pbgrpc.dart";

abstract interface class BoardApi {
  Stream<Snapshot> watch(String token);

  Future<Snapshot> log(String token, LogRequest request);
}

final class GrpcBoardApi implements BoardApi {
  const GrpcBoardApi(this.client);

  final BoardClient client;

  static const _calls = Calls();

  @override
  Stream<Snapshot> watch(String token) => client
      .watch(WatchRequest(), options: _calls.streaming(token))
      .map((response) => response.snapshot);

  @override
  Future<Snapshot> log(String token, LogRequest request) async =>
      (await client.log(request, options: _calls.as(token))).snapshot;
}

final boardApi = Store<BoardApi>.derive(
  (s) => GrpcBoardApi(BoardClient(channel(s))),
  debugLabel: "boardApi",
);
