import "dart:math";

import "package:flutter_test/flutter_test.dart";
import "package:repcircle/enrol/model/invite_link.dart";

void main() {
  final random = Random(7);
  final codes = List<String>.generate(
    200,
    (_) => String.fromCharCodes(
      List<int>.generate(
        1 + random.nextInt(40),
        (_) => 33 + random.nextInt(94),
      ),
    ),
  );

  test("a link's fragment parses back to its invite", () {
    for (final code in codes) {
      expect(InviteLink.parse(InviteLink(code: code).fragment)?.code, code);
    }
  });

  test("a link's fragment parses back without its leading hash", () {
    for (final code in codes) {
      final fragment = InviteLink(code: code).fragment.substring(1);
      expect(InviteLink.parse(fragment)?.code, code);
    }
  });

  test("a fragment without an invite is no invite", () {
    for (final fragment in ["", "#", "#join=", "join=", "#/new", "#x=join=a"]) {
      expect(InviteLink.parse(fragment), isNull);
    }
  });
}
