import "package:flutter/material.dart";
import "package:repcircle/app/failure_view.dart";
import "package:repcircle/board/model/live.dart";

class LiveStatus extends StatelessWidget {
  const LiveStatus({super.key, required this.state});

  final Live state;

  @override
  Widget build(BuildContext context) => switch (state) {
    LiveIdle() => const SizedBox.shrink(),
    LiveOpen() => Text(
      "Live",
      style: TextStyle(color: Theme.of(context).colorScheme.primary),
    ),
    LiveConnecting(:final last) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(last == null ? "Connecting" : "Reconnecting"),
        const LinearProgressIndicator(),
      ],
    ),
    LiveReconnecting(:final failure, :final wait) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Reconnecting in ${wait.inSeconds} s"),
        FailureView(failure: failure),
      ],
    ),
  };
}
