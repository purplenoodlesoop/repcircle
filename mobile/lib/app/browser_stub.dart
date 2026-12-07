import "package:repcircle/app/browser.dart";

final class PageBrowser implements Browser {
  const PageBrowser();

  @override
  String get fragment => "";

  @override
  String get timezone => "UTC";

  @override
  void reload() {}
}
