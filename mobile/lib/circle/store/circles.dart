import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/enrol/model/invite_link.dart";
import "package:repcircle/storage/database.dart";

final circlesLoaded = Event<void>(debugLabel: "circlesLoaded");

final enrolled = Event<Circle>(debugLabel: "enrolled");

final inviteRotated = Event<Circle>(debugLabel: "inviteRotated");

final circleNamed = Event<Circle>(debugLabel: "circleNamed");

final circleSelected = Event<String>(debugLabel: "circleSelected");

final circles = Store<Circles>.accum((ctx) {
  ctx
    ..on(circlesLoaded, (_) async* {
      final rows = await database(ctx).allCircles().get();
      yield Circles.loaded(rows.map(Circle.fromRow).toIList());
    }, concurrency: Concurrency.restart)
    ..on(enrolled, (circle) async* {
      yield ctx.current.withCircle(circle);
    })
    ..on(inviteRotated, (circle) async* {
      yield ctx.current.withCircle(circle);
    })
    ..on(circleNamed, (circle) async* {
      await database(ctx).setName(name: circle.name, groupId: circle.groupId);
      final held = ctx.current.known
          .where((c) => c.groupId == circle.groupId)
          .firstOrNull;
      if (held != null) {
        yield ctx.current.withCircle(held.copyWith(name: circle.name));
      }
    }, concurrency: Concurrency.queue);
  unawaited(circlesLoaded(ctx));
  return const Circles.loading();
}, debugLabel: "circles");

final selection = Store<String?>.accum((ctx) {
  ctx
    ..on(circleSelected, (groupId) async* {
      yield groupId;
    })
    ..on(enrolled, (circle) async* {
      yield circle.groupId;
    });
  return null;
}, debugLabel: "selection");

final openedInvite = Store<String?>.accum(
  (ctx) => InviteLink.parse(browser(ctx).fragment)?.code,
  debugLabel: "openedInvite",
);

final currentCircle = Store<Circle?>.derive((s) {
  final known = circles(s);
  final opened = openedInvite(s);
  final held = known.known.where((c) => c.invite == opened).firstOrNull;
  return known.pick(selection(s) ?? held?.groupId);
}, debugLabel: "currentCircle");
