import "dart:js_interop";
import "dart:js_interop_unsafe";

import "package:repcircle/app/browser.dart";
import "package:web/web.dart" as web;

final class PageBrowser implements Browser {
  const PageBrowser();

  @override
  String get fragment => _global("repcircleFragment") ?? "";

  @override
  String get timezone => _global("repcircleTimezone") ?? "UTC";

  @override
  void reload() => web.window.location.reload();

  String? _global(String name) =>
      globalContext.getProperty<JSString?>(name.toJS)?.toDart;
}
