import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart";
import "package:repcircle/app/browser.dart";

final class Drafts {
  Drafts({required String timezone})
    : timezone = TextEditingController(text: timezone);

  final name = TextEditingController();

  final nickname = TextEditingController();

  final TextEditingController timezone;

  void dispose() {
    name.dispose();
    nickname.dispose();
    timezone.dispose();
  }
}

final drafts = Store<Drafts>.accum((ctx) {
  final created = Drafts(timezone: browser(ctx).timezone);
  ctx.on(ctx.dispose, (_) async* {
    created.dispose();
  });
  return created;
}, debugLabel: "drafts");
