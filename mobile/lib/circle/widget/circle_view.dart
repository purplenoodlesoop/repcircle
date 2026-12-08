import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/router.dart";
import "package:repcircle/board/widget/board_view.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/circle/widget/invite_card.dart";

class CircleView extends StatelessWidget {
  const CircleView({super.key, required this.circle, required this.all});

  final Circle circle;

  final IList<Circle> all;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16,
    children: [
      _Switcher(circle: circle, all: all),
      Text("You are ${circle.nickname}."),
      BoardView(circle: circle),
      InviteCard(circle: circle),
      OutlinedButton(
        onPressed: () => context.router.push(const CreateRoute()),
        child: const Text("New circle"),
      ),
    ],
  );
}

class _Switcher extends StatelessWidget {
  const _Switcher({required this.circle, required this.all});

  final Circle circle;

  final IList<Circle> all;

  @override
  Widget build(BuildContext context) => DropdownButton<String>(
    isExpanded: true,
    value: circle.groupId,
    items: [
      for (final c in all)
        DropdownMenuItem(value: c.groupId, child: Text(c.title)),
    ],
    onChanged: (groupId) {
      if (groupId != null) {
        unawaited(context.fire(circleSelected, groupId));
      }
    },
  );
}
