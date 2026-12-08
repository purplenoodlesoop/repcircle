import "dart:async";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/board/model/amount.dart";
import "package:repcircle/board/store/log_form.dart";
import "package:repcircle/board/store/outbox.dart";

class LogForm extends StatelessWidget {
  const LogForm({super.key});

  @override
  Widget build(BuildContext context) {
    final picked = context.state(pickedActivity);
    final amount = context.state(amountTyped);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final activity in ActivityNames.shown)
              ChoiceChip(
                label: Text(activity.label),
                selected: activity == picked,
                onSelected: (_) =>
                    unawaited(context.fire(activityPicked, activity)),
              ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: TextField(
                controller: amount,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: "How many",
                  helperText: "1 to 1,000,000",
                ),
              ),
            ),
            _LogButton(amount: amount),
          ],
        ),
      ],
    );
  }
}

class _LogButton extends StatelessWidget {
  const _LogButton({required this.amount});

  final TextEditingController amount;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: amount,
    builder: (context, typed, _) {
      final count = typed.text.amount;
      return FilledButton(
        onPressed: count == null
            ? null
            : () {
                amount.clear();
                unawaited(
                  context.fire(logRequested, (
                    activity: context.state(pickedActivity, listen: false),
                    amount: count,
                  )),
                );
              },
        child: const Text("Log"),
      );
    },
  );
}
