import "package:caffeine/caffeine.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/enrol/model/invite_link.dart";
import "package:repcircle/enrol/store/enrol.dart";

final invitationDismissed = Event<void>(debugLabel: "invitationDismissed");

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
