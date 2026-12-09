import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/board/store/board_api.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

final class OneStreamApi implements BoardApi {
  OneStreamApi(this.stream);

  final Stream<Snapshot> stream;

  final tokens = <String>[];

  @override
  Stream<Snapshot> watch(String token) {
    tokens.add(token);
    return tokens.length == 1 ? stream : StreamController<Snapshot>().stream;
  }

  @override
  Future<Snapshot> log(String token, LogRequest request) =>
      Future.error(const GrpcError.unimplemented());
}

const groupId = "63bf74e1c0ffee";

Future<LocalDatabase> joined({String name = ""}) async {
  final db = LocalDatabase(NativeDatabase.memory());
  await db.putCircle(
    groupId: groupId,
    memberId: "m2",
    token: "t2",
    invite: "inv",
    name: name,
    nickname: "Bo",
    creator: false,
  );
  return db;
}

Scope over(LocalDatabase db, BoardApi api) => Scope(
  overrides: {
    database.overrideWith(Store.accum((_) => db)),
    boardApi.overrideWith(Store.derive((_) => api)),
  },
);

Future<Circle> first(Scope scope, bool Function(Circle) wanted) async {
  final now = scope.read<Circle?>(currentCircle);
  if (now != null && wanted(now)) {
    return now;
  }
  final next = await scope
      .stream(currentCircle)
      .firstWhere((c) => c != null && wanted(c));
  return next!;
}

Future<Circle> loaded(Scope scope) => first(scope, (_) => true);

Future<Circle> namedAs(Scope scope, String name) =>
    first(scope, (c) => c.name == name);

void main() {
  test("a joined circle shows its name from the snapshot", () async {
    final db = await joined();
    final api = OneStreamApi(
      Stream.value(Snapshot(groupId: groupId, name: "Morning Crew")),
    );
    final scope = over(db, api);
    scope.stream(live).listen((_) {});
    final circle = await namedAs(scope, "Morning Crew");
    expect(circle.title, "Morning Crew");
    expect(
      (circle.memberId, circle.token, circle.invite, circle.creator),
      ("m2", "t2", "inv", false),
    );
    await Future<void>.delayed(Duration.zero);
    expect(api.tokens, ["t2"]);
    scope.dispose();
    await db.close();
  });

  test("the received name survives a reload", () async {
    final db = await joined();
    final first = over(
      db,
      OneStreamApi(
        Stream.value(Snapshot(groupId: groupId, name: "Morning Crew")),
      ),
    );
    first.stream(live).listen((_) {});
    await namedAs(first, "Morning Crew");
    await Future<void>.delayed(Duration.zero);
    first.dispose();

    final reloaded = over(db, OneStreamApi(const Stream.empty()));
    final circle = await loaded(reloaded);
    expect(circle.title, "Morning Crew");
    expect((circle.memberId, circle.token), ("m2", "t2"));
    await Future<void>.delayed(Duration.zero);
    reloaded.dispose();
    await db.close();
  });

  test("the fallback shows only until a name is known", () async {
    final db = await joined();
    final silent = StreamController<Snapshot>();
    final scope = over(db, OneStreamApi(silent.stream));
    scope.stream(live).listen((_) {});
    expect((await loaded(scope)).title, "Circle 63bf74");
    silent.add(Snapshot(groupId: groupId, name: ""));
    await scope.stream(live).firstWhere((l) => l.shown != null);
    await Future<void>.delayed(Duration.zero);
    expect(scope.read(currentCircle)!.title, "Circle 63bf74");
    silent.add(Snapshot(groupId: groupId, name: "Morning Crew"));
    expect((await namedAs(scope, "Morning Crew")).title, "Morning Crew");
    silent.add(Snapshot(groupId: groupId, name: ""));
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(scope.read(currentCircle)!.title, "Morning Crew");
    expect((await db.allCircles().getSingle()).name, "Morning Crew");
    scope.dispose();
    await silent.close();
    await db.close();
  });
}
