import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/board/model/live.dart";
import "package:repcircle/board/model/log_entry.dart";
import "package:repcircle/board/model/outbox.dart";
import "package:repcircle/board/store/board_api.dart";
import "package:repcircle/board/store/calendar.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/board/store/outbox.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

const today = "2026-12-08";

final class ScriptedApi implements BoardApi {
  ScriptedApi(this.answers, {this.hang = false});

  final bool hang;

  final List<GrpcError?> answers;

  final keys = <String>[];

  @override
  Stream<Snapshot> watch(String token) => const Stream.empty();

  @override
  Future<Snapshot> log(String token, LogRequest request) async {
    keys.add(request.key);
    if (answers.isEmpty && hang) {
      await Completer<void>().future;
    }
    final answer = answers.isEmpty
        ? const GrpcError.unavailable("down")
        : answers.removeAt(0);
    if (answer != null) {
      throw answer;
    }
    return Snapshot(groupId: "g1", day: today);
  }
}

final dayShown = Event<Snapshot>(debugLabel: "dayShown");

final launching = Store<Live>.accum((ctx) {
  ctx.on(dayShown, (snapshot) async* {
    yield Live.live(snapshot);
  });
  return const Live.connecting();
}, debugLabel: "launching");

final class FixedCalendar extends Calendar {
  const FixedCalendar(this.clock);

  final String? clock;

  @override
  String? today(String timezone) => clock;
}

final boardOutdated = Event<void>(debugLabel: "boardOutdated");

final liveBoard = Store<Live>.accum((ctx) {
  ctx
    ..on(dayShown, (snapshot) async* {
      yield Live.live(snapshot);
    })
    ..on(boardOutdated, (_) async* {
      yield ctx.current.dropped(const Failure.outdated(), Duration.zero);
    });
  return Live.live(Snapshot(groupId: "g1", day: today));
}, debugLabel: "liveBoard");

final staleBoard = Store<Live>.accum((ctx) {
  ctx.on(dayShown, (snapshot) async* {
    yield Live.live(snapshot);
  });
  return Live.reconnecting(
    last: Snapshot(groupId: "g1", day: "2026-12-07", timezone: "Asia/Tokyo"),
    failure: const Failure.transport(code: "UNAVAILABLE", detail: ""),
    wait: const Duration(seconds: 15),
  );
}, debugLabel: "staleBoard");

final outdatedBoard = Store<Live>.accum(
  (_) => Live.reconnecting(
    last: Snapshot(groupId: "g1", day: today),
    failure: const Failure.outdated(),
    wait: const Duration(seconds: 15),
  ),
  debugLabel: "outdatedBoard",
);

final class Harness {
  Harness({
    required LocalDatabase db,
    required ScriptedApi api,
    Store<Live>? board,
    String? clock,
  }) : scope = Scope(
         overrides: {
           database.overrideWith(Store.accum((_) => db)),
           boardApi.overrideWith(Store.derive((_) => api)),
           live.overrideWith(
             board ??
                 Store.accum(
                   (_) => Live.live(Snapshot(groupId: "g1", day: today)),
                 ),
           ),
           calendar.overrideWith(Store.accum((_) => FixedCalendar(clock))),
           backoff.overrideWith(
             Store.accum(
               (_) => const Backoff(steps: IListConst([Duration.zero])),
             ),
           ),
         },
       );

  final Scope scope;

  Future<void> ready() async {
    scope.read(outbox);
    if (scope.read(currentCircle) == null) {
      await scope.stream(currentCircle).firstWhere((c) => c != null);
    }
  }

  Future<Outbox> until(bool Function(Outbox) settled) {
    final now = scope.read(outbox);
    return settled(now)
        ? Future.value(now)
        : scope.stream(outbox).firstWhere(settled);
  }
}

void main() {
  late LocalDatabase db;

  setUp(() async {
    db = LocalDatabase(NativeDatabase.memory());
    await db.putCircle(
      groupId: "g1",
      memberId: "m1",
      token: "t1",
      invite: "inv",
      name: "Gym",
      nickname: "Al",
      creator: true,
    );
  });

  tearDown(() => db.close());

  test("a lost log is kept and retried with the same key", () async {
    final api = ScriptedApi([
      const GrpcError.unavailable("lost"),
      const GrpcError.unknown("lost"),
      null,
    ]);
    final harness = Harness(db: db, api: api);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 20,
    ));
    await harness.until((box) => box.pending.isEmpty);
    expect(api.keys, hasLength(3));
    expect(api.keys.toSet(), {"$today/squats/1"});
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("an unconfirmed entry is kept in storage, shown, and resumed", () async {
    final first = Harness(
      db: db,
      api: ScriptedApi([const GrpcError.unavailable("lost")], hang: true),
    );
    await first.ready();
    await first.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_STEPS,
      amount: 5000,
    ));
    final shown = await first.until(
      (box) => box.pending.any((p) => p.failure != null),
    );
    await Future<void>.delayed(Duration.zero);
    first.scope.dispose();
    final key = shown.pending.single.entry.key;
    expect((await db.allPending().get()).single.logKey, key);
    final api = ScriptedApi([null]);
    final second = Harness(db: db, api: api);
    second.scope.read(outbox);
    await second.until((box) => box.pending.isEmpty && api.keys.isNotEmpty);
    expect(api.keys, [key]);
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    second.scope.dispose();
  });

  test("an entry for a day that has passed is dropped with a notice", () async {
    const past = LogEntry(
      groupId: "g1",
      key: "2026-12-07/pushups/4",
      activity: Activity.ACTIVITY_PUSHUPS,
      amount: 30,
      day: "2026-12-07",
    );
    await past.keepIn(db);
    final api = ScriptedApi([const GrpcError.failedPrecondition("day")]);
    final harness = Harness(db: db, api: api);
    final box = await harness.until((box) => box.notices.isNotEmpty);
    expect(box.notices.single, const Notice.dayOver(past));
    expect(box.pending, isEmpty);
    expect(api.keys, [past.key]);
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a refusal on the live day is held, then resent with its key", () async {
    final api = ScriptedApi([const GrpcError.failedPrecondition("old"), null]);
    final harness = Harness(db: db, api: api, board: liveBoard);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 3,
    ));
    await harness.until((box) => box.pending.any((p) => p.awaitingDay));
    await harness.scope.fire(
      dayShown,
      Snapshot(groupId: "g1", day: today, timezone: "UTC"),
    );
    final box = await harness.until(
      (box) => box.pending.isEmpty && api.keys.length > 1,
    );
    expect(box.notices, isEmpty);
    expect(api.keys, hasLength(2));
    expect(api.keys.toSet(), hasLength(1));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a refusal waits for its circle's day, then drops a past day", () async {
    const past = LogEntry(
      groupId: "g1",
      key: "2026-12-07/steps/9",
      activity: Activity.ACTIVITY_STEPS,
      amount: 40,
      day: "2026-12-07",
    );
    await past.keepIn(db);
    final api = ScriptedApi([const GrpcError.failedPrecondition("day")]);
    final harness = Harness(db: db, api: api, board: launching);
    final waiting = await harness.until(
      (box) => box.pending.any((p) => p.awaitingDay),
    );
    expect(waiting.pending.single.failure, isNull);
    expect(waiting.notices, isEmpty);
    await harness.scope.fire(
      dayShown,
      Snapshot(groupId: "g2", day: "2026-12-09"),
    );
    expect(harness.scope.read(outbox).pending.single.awaitingDay, isTrue);
    expect(await db.allPending().get(), hasLength(1));
    await harness.scope.fire(dayShown, Snapshot(groupId: "g1", day: today));
    final box = await harness.until((box) => box.notices.isNotEmpty);
    expect(box.notices.single, const Notice.dayOver(past));
    expect(box.pending, isEmpty);
    expect(api.keys, [past.key]);
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a refusal waits for its circle's day, then resends today's", () async {
    const entry = LogEntry(
      groupId: "g1",
      key: "$today/steps/9",
      activity: Activity.ACTIVITY_STEPS,
      amount: 40,
      day: today,
    );
    await entry.keepIn(db);
    final api = ScriptedApi([const GrpcError.failedPrecondition("old"), null]);
    final harness = Harness(db: db, api: api, board: launching);
    await harness.until((box) => box.pending.any((p) => p.awaitingDay));
    await harness.scope.fire(dayShown, Snapshot(groupId: "g1", day: today));
    final box = await harness.until(
      (box) => box.pending.isEmpty && api.keys.length > 1,
    );
    expect(box.notices, isEmpty);
    expect(api.keys, [entry.key, entry.key]);
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("the circle's day is the later of its snapshot and its clock", () {
    final snapshot = Snapshot(day: "2026-12-07", timezone: "Asia/Tokyo");
    expect(const FixedCalendar("2026-12-08").current(snapshot), "2026-12-08");
    expect(const FixedCalendar("2026-12-06").current(snapshot), "2026-12-07");
    expect(const FixedCalendar(null).current(snapshot), "2026-12-07");
  });

  test(
    "a stale board after midnight holds a refused old-day entry, then drops it",
    () async {
      const past = LogEntry(
        groupId: "g1",
        key: "2026-12-07/squats/5",
        activity: Activity.ACTIVITY_SQUATS,
        amount: 10,
        day: "2026-12-07",
      );
      await past.keepIn(db);
      final api = ScriptedApi([const GrpcError.failedPrecondition("day")]);
      final harness = Harness(
        db: db,
        api: api,
        board: staleBoard,
        clock: "2026-12-08",
      );
      final held = await harness.until(
        (box) => box.pending.any((p) => p.awaitingDay),
      );
      expect(held.pending.single.failure, isNull);
      await harness.scope.fire(
        dayShown,
        Snapshot(groupId: "g1", day: "2026-12-08"),
      );
      final box = await harness.until((box) => box.notices.isNotEmpty);
      expect(box.notices.single, const Notice.dayOver(past));
      expect(box.pending, isEmpty);
      expect(await db.allPending().get(), isEmpty);
      await Future<void>.delayed(Duration.zero);
      harness.scope.dispose();
    },
  );

  test("a log on a stale board after midnight is dated today", () async {
    final api = ScriptedApi([null]);
    final harness = Harness(
      db: db,
      api: api,
      board: staleBoard,
      clock: "2026-12-08",
    );
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_PUSHUPS,
      amount: 12,
    ));
    await harness.until((box) => box.pending.isEmpty && api.keys.isNotEmpty);
    expect(api.keys, ["2026-12-08/pushups/1"]);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a live board's day wins over a clock that runs ahead", () async {
    final api = ScriptedApi([const GrpcError.failedPrecondition("day"), null]);
    final harness = Harness(db: db, api: api, clock: "2026-12-09");
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 8,
    ));
    final box = await harness.until(
      (box) => box.pending.any((p) => p.awaitingDay),
    );
    expect(api.keys, ["$today/squats/1"]);
    expect(box.pending.single.failure, isNull);
    expect(box.notices, isEmpty);
    expect(await db.allPending().get(), hasLength(1));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a held entry is shown as outdated once the board is", () async {
    final api = ScriptedApi([
      const GrpcError.failedPrecondition("old"),
      const GrpcError.failedPrecondition("old"),
    ], hang: true);
    final harness = Harness(db: db, api: api, board: liveBoard);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_PUSHUPS,
      amount: 5,
    ));
    await harness.until((box) => box.pending.any((p) => p.awaitingDay));
    await harness.scope.fire(boardOutdated, null);
    final box = await harness.until(
      (box) => box.pending.any((p) => p.failure != null),
    );
    expect(box.pending.single.failure, const Failure.outdated());
    expect(box.pending.single.awaitingDay, isFalse);
    expect(api.keys.toSet(), hasLength(1));
    expect(await db.allPending().get(), hasLength(1));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a refusal is shown as outdated only when the board is", () async {
    const entry = LogEntry(
      groupId: "g1",
      key: "$today/steps/2",
      activity: Activity.ACTIVITY_STEPS,
      amount: 100,
      day: today,
    );
    await entry.keepIn(db);
    final api = ScriptedApi([
      const GrpcError.failedPrecondition("old"),
    ], hang: true);
    final harness = Harness(
      db: db,
      api: api,
      board: outdatedBoard,
      clock: "2026-12-09",
    );
    final box = await harness.until(
      (box) => box.pending.any((p) => p.failure != null),
    );
    expect(box.pending.single.failure, const Failure.outdated());
    expect(box.notices, isEmpty);
    expect(await db.allPending().get(), hasLength(1));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("another refusal drops the entry and shows its code", () async {
    final api = ScriptedApi([const GrpcError.resourceExhausted("limit")]);
    final harness = Harness(db: db, api: api);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 3,
    ));
    final box = await harness.until((box) => box.notices.isNotEmpty);
    expect(box.notices.single, isA<LogRefused>());
    expect(box.notices.single.technical, startsWith("RESOURCE_EXHAUSTED"));
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a discarded entry is removed and no longer sent", () async {
    final api = ScriptedApi([]);
    final harness = Harness(db: db, api: api);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 3,
    ));
    final shown = await harness.until(
      (box) => box.pending.any((p) => p.failure != null),
    );
    await harness.scope.fire(entryDiscarded, shown.pending.single.entry);
    expect(harness.scope.read(outbox).pending, isEmpty);
    expect(await db.allPending().get(), isEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final sent = api.keys.length;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(api.keys, hasLength(sent));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });
}
