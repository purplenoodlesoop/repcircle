import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/board/model/log_entry.dart";
import "package:repcircle/board/model/log_key.dart";
import "package:repcircle/board/model/outbox.dart";
import "package:repcircle/board/store/board_api.dart";
import "package:repcircle/board/store/calendar.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

typedef LogDraft = ({Activity activity, int amount});

final logRequested = Event<LogDraft>(debugLabel: "logRequested");

final entryQueued = Event<LogEntry>(debugLabel: "entryQueued");

final entryDiscarded = Event<LogEntry>(debugLabel: "entryDiscarded");

final noticeDismissed = Event<Notice>(debugLabel: "noticeDismissed");

final outboxResumed = Event<void>(debugLabel: "outboxResumed");

final outbox = Store<Outbox>.accum((ctx) {
  final closed = Completer<void>();
  String? dayOf(String groupId) => switch (live(ctx).shown) {
    final snapshot? when snapshot.groupId == groupId => calendar(
      ctx,
    ).current(snapshot),
    _ => null,
  };

  Stream<Outbox> send(LogEntry entry) async* {
    final db = database(ctx);
    for (final delay in backoff(ctx).delays) {
      if (closed.isCompleted || !ctx.current.holds(entry)) {
        return;
      }
      final Failure failure;
      try {
        final circle = await db.circleOf(groupId: entry.groupId).getSingle();
        await boardApi(ctx).log(circle.token, entry.request);
        await entry.dropFrom(db);
        yield ctx.current.without(entry);
        return;
      } on Object catch (error) {
        failure = Failure.of(error);
      }
      if (closed.isCompleted) {
        return;
      }
      final day = dayOf(entry.groupId);
      switch (failure) {
        case TransportFailure():
          yield ctx.current.failing(entry, failure);
          await Future<void>.delayed(delay);
        case OutdatedFailure() when day == null:
          yield ctx.current.awaitingDay(entry);
          return;
        case OutdatedFailure() when day != null && entry.before(day):
          await entry.dropFrom(db);
          yield ctx.current.noting(entry, Notice.dayOver(entry));
          return;
        case OutdatedFailure():
          yield ctx.current.failing(entry, failure);
          await Future<void>.delayed(delay);
        case RefusedFailure() || LocalFailure():
          await entry.dropFrom(db);
          yield ctx.current.noting(entry, Notice.refused(entry, failure));
          return;
      }
    }
  }

  ctx
    ..on(ctx.dispose, (_) {
      closed.complete();
      return const Stream.empty();
    })
    ..on(outboxResumed, (_) async* {
      final rows = await database(ctx).allPending().get();
      final entries = rows.map(LogEntry.fromRow).toIList();
      yield entries.fold(ctx.current, (box, entry) => box.withEntry(entry));
      for (final entry in entries) {
        unawaited(entryQueued(ctx, entry));
      }
    }, concurrency: Concurrency.drop)
    ..on(logRequested, (draft) async* {
      final circle = currentCircle(ctx);
      final snapshot = live(ctx).shown;
      if (circle == null ||
          snapshot == null ||
          snapshot.groupId != circle.groupId) {
        return;
      }
      final db = database(ctx);
      final LogEntry entry;
      try {
        final seq = (await db.nextLogSequence()).single;
        entry = LogEntry.keyed(
          groupId: circle.groupId,
          key: LogKey(
            day: calendar(ctx).current(snapshot),
            activity: draft.activity,
            seq: seq,
          ),
          amount: draft.amount,
        );
        await entry.keepIn(db);
      } on Object catch (error) {
        yield ctx.current.warning(
          Notice.unsaved(Failure.local(error.toString())),
        );
        return;
      }
      yield ctx.current.withEntry(entry);
      unawaited(entryQueued(ctx, entry));
    }, concurrency: Concurrency.queue)
    ..on(entryQueued, send, concurrency: Concurrency.parallel)
    ..on(live, (state) async* {
      final snapshot = state.shown;
      if (snapshot == null) {
        return;
      }
      for (final entry in ctx.current.awaitingIn(snapshot.groupId)) {
        if (entry.before(calendar(ctx).current(snapshot))) {
          await entry.dropFrom(database(ctx));
          yield ctx.current.noting(entry, Notice.dayOver(entry));
        } else {
          yield ctx.current.resending(entry);
          unawaited(entryQueued(ctx, entry));
        }
      }
    }, concurrency: Concurrency.queue)
    ..on(entryDiscarded, (entry) async* {
      await entry.dropFrom(database(ctx));
      yield ctx.current.without(entry);
    }, concurrency: Concurrency.queue)
    ..on(noticeDismissed, (notice) async* {
      yield ctx.current.dismissing(notice);
    });
  unawaited(outboxResumed(ctx));
  return Outbox.empty;
}, debugLabel: "outbox");
