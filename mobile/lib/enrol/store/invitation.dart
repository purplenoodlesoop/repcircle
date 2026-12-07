import "package:caffeine/caffeine.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/invite_link.dart";

final invitationDismissed = Event<void>(debugLabel: "invitationDismissed");

final invitation = Store<InviteLink?>.accum((ctx) {
  ctx
    ..on(invitationDismissed, (_) async* {
      yield null;
    })
    ..on(enrolled, (_) async* {
      yield null;
    });
  return InviteLink.parse(browser(ctx).fragment);
}, debugLabel: "invitation");
