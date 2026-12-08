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
import "package:repcircle/board/store/live.dart";
import "package:repcircle/board/store/outbox.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

const today = "2026-12-08";

final class ScriptedApi implements BoardApi {
  ScriptedApi(this.answers);

  final List<GrpcError?> answers;

  final keys = <String>[];

  @override
  Stream<Snapshot> watch(String token) => const Stream.empty();

  @override
  Future<Snapshot> log(String token, LogRequest request) async {
    keys.add(request.key);
    final answer = answers.isEmpty
        ? const GrpcError.unavailable("down")
        : answers.removeAt(0);
    if (answer != null) {
      throw answer;
    }
    return Snapshot(groupId: "g1", day: today);
  }
}

final class Harness {
  Harness({required LocalDatabase db, required ScriptedApi api, Live? shown})
    : scope = Scope(
        overrides: {
          database.overrideWith(Store.accum((_) => db)),
          boardApi.overrideWith(Store.derive((_) => api)),
          live.overrideWith(
            Store.accum(
              (_) => shown ?? Live.live(Snapshot(groupId: "g1", day: today)),
            ),
          ),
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
    final first = Harness(db: db, api: ScriptedApi([]));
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

  test("a refusal on the current day is retried, not dropped", () async {
    final api = ScriptedApi([const GrpcError.failedPrecondition("old"), null]);
    final harness = Harness(db: db, api: api);
    await harness.ready();
    await harness.scope.fire(logRequested, (
      activity: Activity.ACTIVITY_SQUATS,
      amount: 3,
    ));
    final box = await harness.until((box) => box.pending.isEmpty);
    expect(box.notices, isEmpty);
    expect(api.keys, hasLength(2));
    expect(api.keys.toSet(), hasLength(1));
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test(
    "a refusal is not taken as a past day without its circle's day",
    () async {
      for (final shown in [
        const Live.reconnecting(
          failure: Failure.outdated(),
          wait: Duration(seconds: 1),
        ),
        Live.live(Snapshot(groupId: "g2", day: "2026-12-09")),
      ]) {
        const entry = LogEntry(
          groupId: "g1",
          key: "$today/steps/9",
          activity: Activity.ACTIVITY_STEPS,
          amount: 40,
          day: today,
        );
        await entry.keepIn(db);
        final api = ScriptedApi([
          const GrpcError.failedPrecondition("old"),
          null,
        ]);
        final harness = Harness(db: db, api: api, shown: shown);
        final box = await harness.until(
          (box) => box.pending.isEmpty && api.keys.isNotEmpty,
        );
        expect(box.notices, isEmpty);
        expect(api.keys, [entry.key, entry.key]);
        expect(await db.allPending().get(), isEmpty);
        await Future<void>.delayed(Duration.zero);
        harness.scope.dispose();
      }
    },
  );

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
