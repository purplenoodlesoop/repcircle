import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/board/model/live.dart";
import "package:repcircle/board/store/board_api.dart";
import "package:repcircle/circle/store/circles.dart";

typedef Watched = ({String groupId, String token});

final boardWatched = Event<Watched?>(debugLabel: "boardWatched");

final reconnectBackoff = Store<Backoff>.accum(
  (_) => const Backoff(
    steps: IListConst([
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 4),
      Duration(seconds: 8),
      Duration(seconds: 15),
    ]),
  ),
  debugLabel: "reconnectBackoff",
);

final silenceLimit = Store<Duration>.accum(
  (_) => const Duration(seconds: 45),
  debugLabel: "silenceLimit",
);

final watchedCircle = Store<Watched?>.derive((s) {
  final circle = currentCircle(s);
  return circle == null ? null : (groupId: circle.groupId, token: circle.token);
}, debugLabel: "watchedCircle");

final live = Store<Live>.accum((ctx) {
  Stream<Live> follow(Watched watched) async* {
    yield const Live.connecting();
    final silence = silenceLimit(ctx);
    var misses = 0;
    while (true) {
      try {
        await for (final snapshot in boardApi(
          ctx,
        ).watch(watched.token).timeout(silence)) {
          misses = 0;
          yield Live.live(snapshot);
          final held = circles(ctx).known
              .where((c) => c.groupId == watched.groupId)
              .firstOrNull;
          if (held != null &&
              snapshot.name.isNotEmpty &&
              snapshot.name != held.name) {
            unawaited(
              ctx.fire(circleNamed, held.copyWith(name: snapshot.name)),
            );
          }
        }
        throw const GrpcError.unavailable("stream closed");
      } on Object catch (error) {
        final failure = error is TimeoutException
            ? Failure.transport(
                code: "SILENT",
                detail: "no update in ${silence.inSeconds} s",
              )
            : Failure.of(error);
        final wait = reconnectBackoff(ctx).delays.elementAt(misses);
        misses += 1;
        yield ctx.current.dropped(failure, wait);
        await Future<void>.delayed(wait);
        yield ctx.current.retrying;
      }
    }
  }

  ctx
    ..on(watchedCircle, (watched) async* {
      unawaited(ctx.fire(boardWatched, watched));
    })
    ..on(boardWatched, (watched) async* {
      if (watched == null) {
        yield const Live.idle();
        return;
      }
      yield* follow(watched);
    }, concurrency: Concurrency.restart);
  unawaited(ctx.fire(boardWatched, watchedCircle(ctx)));
  return const Live.idle();
}, debugLabel: "live");
