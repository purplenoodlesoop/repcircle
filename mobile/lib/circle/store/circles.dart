import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/storage/database.dart";

final circlesLoaded = Event<void>(debugLabel: "circlesLoaded");

final enrolled = Event<Circle>(debugLabel: "enrolled");

final inviteRotated = Event<Circle>(debugLabel: "inviteRotated");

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
    });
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

final currentCircle = Store<Circle?>.derive(
  (s) => circles(s).pick(selection(s)),
  debugLabel: "currentCircle",
);
