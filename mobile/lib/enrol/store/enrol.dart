import "dart:async";

import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/storage/database.dart";

final enrolRequested = Event<EnrolRequest>(debugLabel: "enrolRequested");

final enrolResumed = Event<void>(debugLabel: "enrolResumed");

final invitationAccepted = Event<String>(debugLabel: "invitationAccepted");

final random = Store<Random>.accum(
  (_) => Random.secure(),
  debugLabel: "random",
);

final enrolStatus = Store<EnrolStatus>.accum((ctx) {
  Stream<EnrolStatus> send(Enrolment enrolment) async* {
    final db = database(ctx);
    yield const EnrolStatus.sending();
    for (final delay in backoff(ctx).delays) {
      try {
        final membership = await enrolment.sendTo(circleApi(ctx));
        final circle = enrolment.enrolledAs(membership);
        await db.transaction(() async {
          await db.putCircle(
            groupId: circle.groupId,
            memberId: circle.memberId,
            token: circle.token,
            invite: circle.invite,
            name: circle.name,
            nickname: circle.nickname,
            creator: circle.creator,
          );
          await db.dropEnrolment(token: circle.token);
        });
        await enrolled(ctx, circle);
        if (enrolment case JoinEnrolment(:final invite)) {
          await invitationAccepted(ctx, invite);
        }
        yield EnrolStatus.enrolled(circle.groupId);
        return;
      } on Object catch (error) {
        final failure = Failure.of(error);
        switch (failure) {
          case TransportFailure():
            yield EnrolStatus.retrying(failure);
            await Future<void>.delayed(delay);
            yield const EnrolStatus.sending();
          case OutdatedFailure():
            yield EnrolStatus.failed(failure);
            return;
          case RefusedFailure():
            await db.dropEnrolment(token: enrolment.token);
            yield EnrolStatus.failed(failure);
            return;
        }
      }
    }
  }

  ctx
    ..on(enrolRequested, (request) async* {
      final enrolment = request.withToken(Enrolment.mint(random(ctx)));
      await enrolment.keepIn(database(ctx));
      yield* send(enrolment);
    }, concurrency: Concurrency.drop)
    ..on(enrolResumed, (_) async* {
      final kept = await database(ctx).pendingEnrolments().get();
      for (final row in kept) {
        yield* send(Enrolment.fromRow(row));
      }
    }, concurrency: Concurrency.drop);
  unawaited(enrolResumed(ctx));
  return const EnrolStatus.idle();
}, debugLabel: "enrolStatus");
