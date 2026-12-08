import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

final activityPicked = Event<Activity>(debugLabel: "activityPicked");

final pickedActivity = Store<Activity>.accum((ctx) {
  ctx.on(activityPicked, (activity) async* {
    yield activity;
  });
  return Activity.ACTIVITY_SQUATS;
}, debugLabel: "pickedActivity");

final amountTyped = Store<TextEditingController>.accum((ctx) {
  final controller = TextEditingController();
  ctx.on(ctx.dispose, (_) async* {
    controller.dispose();
  });
  return controller;
}, debugLabel: "amountTyped");
