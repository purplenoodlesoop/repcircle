import "package:caffeine/caffeine.dart";
import "package:repcircle/app/browser_stub.dart"
    if (dart.library.js_interop) "package:repcircle/app/browser_web.dart";

abstract interface class Browser {
  String get fragment;

  String get timezone;

  void reload();
}

final browser = Store<Browser>.accum(
  (_) => const PageBrowser(),
  debugLabel: "browser",
);
