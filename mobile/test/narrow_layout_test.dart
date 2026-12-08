import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/frame.dart";
import "package:repcircle/board/model/live.dart";
import "package:repcircle/board/model/log_entry.dart";
import "package:repcircle/board/model/outbox.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/board/store/outbox.dart";
import "package:repcircle/board/widget/board_view.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

const circle = Circle(
  groupId: "g1",
  memberId: "m1",
  token: "t1",
  invite: "invite-code-that-is-long-enough-to-wrap-0123456789",
  name: "The longest circle name anyone typed",
  nickname: "Nickname-of-24-letters!!",
  creator: true,
);

const entry = LogEntry(
  groupId: "g1",
  key: "2026-12-08/pushups/1234567",
  activity: Activity.ACTIVITY_PUSHUPS,
  amount: 1000000,
  day: "2026-12-08",
);

Snapshot crowded() => Snapshot(
  groupId: "g1",
  day: "2026-12-08",
  leaderboards: [
    for (final activity in [
      Activity.ACTIVITY_SQUATS,
      Activity.ACTIVITY_PUSHUPS,
      Activity.ACTIVITY_STEPS,
    ])
      Leaderboard(
        activity: activity,
        standings: [
          for (final rank in List.generate(50, (i) => i + 1))
            Standing(
              memberId: "m$rank",
              nickname: "WWWWWWWWWWWWWWWWWWWWWWW$rank",
              total: Int64(1000000000),
              rank: rank,
            ),
        ],
      ),
  ],
);

void main() {
  testWidgets("the board fits 320 px without sideways scroll", (tester) async {
    tester.view
      ..physicalSize = const Size(320, 12000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const failure = Failure.transport(code: "UNAVAILABLE", detail: "x");
    final scope = Scope(
      overrides: {
        live.overrideWith(
          Store.accum(
            (_) => Live.reconnecting(
              last: crowded(),
              failure: failure,
              wait: const Duration(seconds: 15),
            ),
          ),
        ),
        outbox.overrideWith(
          Store.accum(
            (_) => const Outbox(
              pending: IListConst([Pending(entry: entry, failure: failure)]),
              notices: IListConst([Notice.dayOver(entry)]),
            ),
          ),
        ),
      },
    );
    addTearDown(scope.dispose);
    await tester.pumpWidget(
      Caffeine(
        scopeFactory: (_) => scope,
        child: MaterialApp(
          home: Frame(
            title: circle.title,
            children: const [BoardView(circle: circle)],
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.textContaining("Reconnecting"), findsOneWidget);
    expect(find.text("Discard"), findsOneWidget);
    expect(
      find
          .byWidgetPredicate(
            (widget) =>
                widget is Scrollable &&
                axisDirectionToAxis(widget.axisDirection) == Axis.horizontal,
          )
          .evaluate()
          .where(
            (scroller) =>
                scroller.findAncestorWidgetOfExactType<EditableText>() == null,
          ),
      isEmpty,
    );
  });
}
