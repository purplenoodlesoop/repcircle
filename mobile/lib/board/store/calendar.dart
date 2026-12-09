import "package:caffeine/caffeine.dart";
import "package:repcircle/board/store/calendar_stub.dart"
    if (dart.library.js_interop) "package:repcircle/board/store/calendar_web.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

abstract class Calendar {
  const Calendar();

  String? today(String timezone);

  String current(Snapshot snapshot) {
    final clock = today(snapshot.timezone);
    return clock != null && clock.compareTo(snapshot.day) > 0
        ? clock
        : snapshot.day;
  }
}

final calendar = Store<Calendar>.accum(
  (_) => const ZoneCalendar(),
  debugLabel: "calendar",
);
