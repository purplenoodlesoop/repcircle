import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/failure_view.dart";
import "package:repcircle/board/model/outbox.dart";
import "package:repcircle/board/store/outbox.dart";

class PendingList extends StatelessWidget {
  const PendingList({super.key, required this.groupId});

  final String groupId;

  @override
  Widget build(BuildContext context) {
    final box = context.state(outbox);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        for (final notice in box.notices) _NoticeView(notice: notice),
        for (final pending in box.of(groupId)) _PendingView(pending: pending),
      ],
    );
  }
}

class _PendingView extends StatelessWidget {
  const _PendingView({required this.pending});

  final Pending pending;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Pending: ${pending.entry.described}"),
          if (pending.failure case final failure?)
            FailureView(failure: failure)
          else if (pending.awaitingDay)
            const Text("Not counted yet. Checking the circle's day.")
          else
            const Text("Sending"),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () =>
                  unawaited(context.fire(entryDiscarded, pending.entry)),
              child: const Text("Discard"),
            ),
          ),
        ],
      ),
    ),
  );
}

class _NoticeView extends StatelessWidget {
  const _NoticeView({required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notice.plain,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          Text(notice.technical, style: Theme.of(context).textTheme.bodySmall),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => unawaited(context.fire(noticeDismissed, notice)),
              child: const Text("Dismiss"),
            ),
          ),
        ],
      ),
    ),
  );
}
