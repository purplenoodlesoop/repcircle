import "dart:js_interop";
import "dart:js_interop_unsafe";

import "package:repcircle/board/store/calendar.dart";

@JS("Intl.DateTimeFormat")
extension type _DateFormat._(JSObject _) implements JSObject {
  external factory _DateFormat(String locale, JSObject options);

  external String format();
}

final class ZoneCalendar extends Calendar {
  const ZoneCalendar();

  @override
  String? today(String timezone) {
    try {
      final options = JSObject()
        ..setProperty("timeZone".toJS, timezone.toJS)
        ..setProperty("year".toJS, "numeric".toJS)
        ..setProperty("month".toJS, "2-digit".toJS)
        ..setProperty("day".toJS, "2-digit".toJS);
      final day = _DateFormat("en-CA", options).format();
      return RegExp(r"^\d{4}-\d{2}-\d{2}$").hasMatch(day) ? day : null;
    } on Object catch (_) {
      return null;
    }
  }
}
