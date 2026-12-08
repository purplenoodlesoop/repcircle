import "package:flutter_test/flutter_test.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/board/model/amount.dart";
import "package:repcircle/board/model/log_key.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

void main() {
  test("a log key is <day>/<activity>/<seq>", () {
    expect(
      ActivityNames.shown
          .map(
            (activity) =>
                LogKey(day: "2026-12-08", activity: activity, seq: 7).text,
          )
          .toList(),
      ["2026-12-08/squats/7", "2026-12-08/pushups/7", "2026-12-08/steps/7"],
    );
  });

  test("keys differ by sequence and stay within the server's 64", () {
    const day = "2026-12-08";
    final keys = [1, 2, 9007199254740991].map(
      (seq) =>
          LogKey(day: day, activity: Activity.ACTIVITY_PUSHUPS, seq: seq).text,
    );
    expect(keys.toSet(), hasLength(3));
    expect(keys.every((key) => key.length <= 64), isTrue);
  });

  test("an amount is a whole number from 1 to 1,000,000", () {
    expect(["1", " 1000000 ", "250"].map((t) => t.amount), [1, 1000000, 250]);
    expect(
      ["", "0", "1000001", "-3", "2.5", "x"].map((t) => t.amount),
      everyElement(isNull),
    );
  });
}
