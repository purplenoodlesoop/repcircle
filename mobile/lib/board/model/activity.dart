import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

extension ActivityNames on Activity {
  static const shown = IListConst([
    Activity.ACTIVITY_SQUATS,
    Activity.ACTIVITY_PUSHUPS,
    Activity.ACTIVITY_STEPS,
  ]);

  String get slug => name.replaceFirst("ACTIVITY_", "").toLowerCase();

  String get label => "${slug[0].toUpperCase()}${slug.substring(1)}";
}
