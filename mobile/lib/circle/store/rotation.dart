import "package:caffeine/caffeine.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/model/rotation.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/storage/database.dart";

final rotateRequested = Event<void>(debugLabel: "rotateRequested");

final rotation = Store<Rotation>.accum((ctx) {
  ctx.on(rotateRequested, (_) async* {
    final circle = currentCircle(ctx);
    if (circle == null || !circle.creator) {
      return;
    }
    yield const Rotation.rotating();
    for (final delay in backoff(ctx).delays) {
      try {
        final invite = await circleApi(ctx).rotate(circle.token);
        await database(ctx)
            .setInvite(invite: invite.code, groupId: circle.groupId);
        await inviteRotated(ctx, circle.invitedBy(invite.code));
        yield const Rotation.idle();
        return;
      } on Object catch (error) {
        final failure = Failure.of(error);
        if (failure is! TransportFailure) {
          yield Rotation.failed(failure);
          return;
        }
        yield Rotation.retrying(failure);
        await Future<void>.delayed(delay);
      }
    }
  }, concurrency: Concurrency.drop);
  return const Rotation.idle();
}, debugLabel: "rotation");
