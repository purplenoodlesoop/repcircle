import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/board/store/live.dart";
import "package:repcircle/board/widget/leaderboard_card.dart";
import "package:repcircle/board/widget/live_status.dart";
import "package:repcircle/board/widget/log_form.dart";
import "package:repcircle/board/widget/pending_list.dart";
import "package:repcircle/circle/model/circle.dart";

class BoardView extends StatelessWidget {
  const BoardView({super.key, required this.circle});

  final Circle circle;

  @override
  Widget build(BuildContext context) {
    final state = context.state(live);
    final snapshot = state.shown;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        LiveStatus(state: state),
        if (snapshot != null) ...[
          Text(
            "Today, ${snapshot.day}",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const LogForm(),
        ],
        PendingList(groupId: circle.groupId),
        if (snapshot != null)
          for (final activity in ActivityNames.shown)
            LeaderboardCard(
              activity: activity,
              standings: snapshot.leaderboards
                  .where((board) => board.activity == activity)
                  .expand((board) => board.standings)
                  .toList(),
              me: circle.memberId,
            ),
      ],
    );
  }
}
