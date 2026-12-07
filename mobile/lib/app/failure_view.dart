import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/app/failure.dart";

class FailureView extends StatelessWidget {
  const FailureView({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          failure.plain,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
        Text(failure.technical, style: Theme.of(context).textTheme.bodySmall),
        if (failure is OutdatedFailure)
          TextButton(
            onPressed: context.state(browser, listen: false).reload,
            child: const Text("Reload"),
          ),
      ],
    ),
  );
}
