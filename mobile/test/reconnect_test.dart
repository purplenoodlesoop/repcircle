import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/board/model/live.dart";
import "package:repcircle/board/store/board_api.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

final class StreamsApi implements BoardApi {
  StreamsApi(this.streams);

  final List<Stream<Snapshot>> streams;

  final tokens = <String>[];

  @override
  Stream<Snapshot> watch(String token) {
    tokens.add(token);
    return streams.isEmpty
        ? StreamController<Snapshot>().stream
        : streams.removeAt(0);
  }

  @override
  Future<Snapshot> log(String token, LogRequest request) =>
      Future.error(const GrpcError.unimplemented());
}

Future<Scope> watching(
  StreamsApi api, {
  Duration silence = const Duration(hours: 1),
}) async {
  final db = LocalDatabase(NativeDatabase.memory());
  await db.putCircle(
    groupId: "g1",
    memberId: "m1",
    token: "t1",
    invite: "inv",
    name: "Gym",
    nickname: "Al",
    creator: false,
  );
  return Scope(
    overrides: {
      database.overrideWith(
        Store.accum((ctx) {
          ctx.on(ctx.dispose, (_) async* {
            await db.close();
          });
          return db;
        }),
      ),
      boardApi.overrideWith(Store.derive((_) => api)),
      silenceLimit.overrideWith(Store.accum((_) => silence)),
      reconnectBackoff.overrideWith(
        Store.accum((_) => const Backoff(steps: IListConst([Duration.zero]))),
      ),
    },
  );
}

void main() {
  test("reconnects after 1, 2, 4 and 8 s, then every 15 s", () {
    final scope = Scope();
    expect(
      scope.read(reconnectBackoff).delays.take(7).map((d) => d.inSeconds),
      [1, 2, 4, 8, 15, 15, 15],
    );
    expect(scope.read(silenceLimit), const Duration(seconds: 45));
    scope.dispose();
  });

  test("a failed stream shows reconnecting, then reconnects", () async {
    final api = StreamsApi([
      Stream.error(const GrpcError.unavailable("dropped")),
      Stream.value(Snapshot(groupId: "g1", day: "2026-12-08")),
    ]);
    final scope = await watching(api);
    final states = <Live>[];
    scope.stream(live).listen(states.add);
    await scope.stream(live).firstWhere((s) => s is LiveOpen);
    expect(
      states.whereType<LiveReconnecting>().single.failure.technical,
      startsWith("UNAVAILABLE"),
    );
    expect(api.tokens, ["t1", "t1"]);
    await Future<void>.delayed(Duration.zero);
    scope.dispose();
  });

  test("a silent stream is dropped and reconnected", () async {
    final first = Snapshot(groupId: "g1", day: "2026-12-07");
    final silent = StreamController<Snapshot>()..add(first);
    final api = StreamsApi([
      silent.stream,
      Stream.value(Snapshot(groupId: "g1", day: "2026-12-08")),
    ]);
    final scope = await watching(
      api,
      silence: const Duration(milliseconds: 30),
    );
    final states = <Live>[];
    scope.stream(live).listen(states.add);
    await scope
        .stream(live)
        .firstWhere((s) => s is LiveOpen && s.snapshot.day == "2026-12-08");
    final dropped = states.whereType<LiveReconnecting>().single;
    expect(dropped.failure.technical, startsWith("SILENT"));
    expect(dropped.last, first);
    expect(api.tokens, ["t1", "t1"]);
    await Future<void>.delayed(Duration.zero);
    scope.dispose();
    await silent.close();
  });
}
