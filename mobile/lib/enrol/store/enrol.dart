import "dart:async";

import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/gen/repcircle/v1/group.pb.dart";
import "package:repcircle/storage/database.dart";

final enrolRequested = Event<EnrolRequest>(debugLabel: "enrolRequested");

final enrolResumed = Event<void>(debugLabel: "enrolResumed");

final invitationAccepted = Event<String>(debugLabel: "invitationAccepted");

final random = Store<Random>.accum(
  (_) => Random.secure(),
  debugLabel: "random",
);

final enrolStatus = Store<EnrolStatus>.accum((ctx) {
  Future<Circle> settle(Enrolment enrolment, Membership membership) async {
    final db = database(ctx);
    final fresh = enrolment.enrolledAs(membership);
    final kept = await db.transaction(() async {
      await db.putCircle(
        groupId: fresh.groupId,
        memberId: fresh.memberId,
        token: fresh.token,
        invite: fresh.invite,
        name: fresh.name,
        nickname: fresh.nickname,
        creator: fresh.creator,
      );
      await db.dropEnrolment(token: enrolment.token);
      return db.circleOf(groupId: fresh.groupId).getSingle();
    });
    return Circle.fromRow(kept);
  }

  Stream<EnrolStatus> finish(Enrolment enrolment, Circle circle) async* {
    await enrolled(ctx, circle);
    if (enrolment case JoinEnrolment(:final invite)) {
      await invitationAccepted(ctx, invite);
    }
    yield EnrolStatus.enrolled(circle.groupId);
  }

  Stream<EnrolStatus> send(Enrolment enrolment) async* {
    final db = database(ctx);
    final held = switch (enrolment) {
      JoinEnrolment(:final invite) =>
        (await db.allCircles().get())
            .where((row) => row.invite == invite)
            .map(Circle.fromRow)
            .firstOrNull,
      CreateEnrolment() => null,
    };
    if (held != null) {
      await db.dropEnrolment(token: enrolment.token);
      yield* finish(enrolment, held);
      return;
    }
    yield const EnrolStatus.sending();
    for (final delay in backoff(ctx).delays) {
      final Membership membership;
      try {
        membership = await enrolment.sendTo(circleApi(ctx));
      } on Object catch (error) {
        final failure = Failure.of(error);
        switch (failure) {
          case TransportFailure():
            yield EnrolStatus.retrying(failure);
            await Future<void>.delayed(delay);
            yield const EnrolStatus.sending();
            continue;
          case OutdatedFailure() || LocalFailure():
            yield EnrolStatus.failed(failure);
            return;
          case RefusedFailure():
            await db.dropEnrolment(token: enrolment.token);
            yield EnrolStatus.failed(failure);
            return;
        }
      }
      final Circle circle;
      try {
        circle = await settle(enrolment, membership);
      } on Object catch (error) {
        yield EnrolStatus.failed(Failure.local(error.toString()));
        return;
      }
      yield* finish(enrolment, circle);
      return;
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
