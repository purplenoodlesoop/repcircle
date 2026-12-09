import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/invite_link.dart";
import "package:repcircle/enrol/model/invite_resolution.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/storage/database.dart";

final invitationDismissed = Event<void>(debugLabel: "invitationDismissed");

final inviteResolveRequested = Event<void>(
  debugLabel: "inviteResolveRequested",
);

final invitation = Store<InviteLink?>.accum((ctx) {
  ctx
    ..on(invitationDismissed, (_) async* {
      yield null;
    })
    ..on(invitationAccepted, (code) async* {
      if (ctx.current?.code == code) {
        yield null;
      }
    });
  return InviteLink.parse(browser(ctx).fragment);
}, debugLabel: "invitation");

final openInvitation = Store<InviteLink?>.derive((s) {
  final invite = invitation(s);
  return switch (circles(s)) {
    CirclesLoading() => null,
    CirclesLoaded(:final all) =>
      invite == null || all.any((c) => c.invite == invite.code) ? null : invite,
  };
}, debugLabel: "openInvitation");

final inviteResolution = Store<InviteResolution>.accum((ctx) {
  ctx
    ..on(inviteResolveRequested, (_) async* {
      final invite = invitation(ctx);
      if (invite == null) {
        yield const InviteResolution.none();
        return;
      }
      final code = invite.code;
      final db = database(ctx);
      final local = (await db.allCircles().get())
          .where((row) => row.invite == code)
          .firstOrNull;
      if (local != null) {
        yield InviteResolution.held(local.groupId);
        return;
      }
      yield InviteResolution.checking(code);
      for (final delay in backoff(ctx).delays) {
        try {
          final groupId = await circleApi(ctx).resolve(code);
          final held = await db.circleOf(groupId: groupId).getSingleOrNull();
          if (held == null) {
            yield InviteResolution.joinable(code);
            return;
          }
          await db.setInvite(invite: code, groupId: groupId);
          await inviteRotated(ctx, Circle.fromRow(held).invitedBy(code));
          await circleSelected(ctx, groupId);
          yield InviteResolution.held(groupId);
          return;
        } on Object catch (error) {
          final failure = Failure.of(error);
          switch (failure) {
            case TransportFailure():
              yield InviteResolution.retrying(code, failure);
              await Future<void>.delayed(delay);
              yield InviteResolution.checking(code);
            case RefusedFailure(code: StatusCode.notFound):
              yield InviteResolution.unknown(code);
              return;
            case RefusedFailure() || OutdatedFailure() || LocalFailure():
              yield InviteResolution.failed(code, failure);
              return;
          }
        }
      }
    }, concurrency: Concurrency.restart)
    ..on(invitationDismissed, (_) async* {
      yield const InviteResolution.none();
    });
  unawaited(inviteResolveRequested(ctx));
  final opened = invitation(ctx);
  return opened == null
      ? const InviteResolution.none()
      : InviteResolution.checking(opened.code);
}, debugLabel: "inviteResolution");
