import "package:flutter/material.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

class LeaderboardCard extends StatelessWidget {
  const LeaderboardCard({
    super.key,
    required this.activity,
    required this.standings,
    required this.me,
  });

  final Activity activity;

  final List<Standing> standings;

  final String me;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(activity.label, style: Theme.of(context).textTheme.titleMedium),
          if (standings.isEmpty) const Text("Nobody yet"),
          for (final standing in standings)
            _Row(standing: standing, mine: standing.memberId == me),
        ],
      ),
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.standing, required this.mine});

  final Standing standing;

  final bool mine;

  @override
  Widget build(BuildContext context) {
    final style = mine ? const TextStyle(fontWeight: FontWeight.bold) : null;
    return Row(
      spacing: 8,
      children: [
        SizedBox(width: 32, child: Text("${standing.rank}", style: style)),
        Expanded(
          child: Text(
            standing.nickname,
            style: style,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text("${standing.total}", style: style),
      ],
    );
  }
}
