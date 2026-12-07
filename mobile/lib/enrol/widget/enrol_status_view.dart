import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/failure_view.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/store/enrol.dart";

class EnrolStatusView extends StatelessWidget {
  const EnrolStatusView({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(enrolStatus)) {
    EnrolIdle() || Enrolled() => const SizedBox.shrink(),
    EnrolSending() => const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: LinearProgressIndicator(),
    ),
    EnrolRetrying(:final failure) ||
    EnrolFailed(:final failure) => FailureView(failure: failure),
  };
}

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key, required this.label, required this.request});

  final String label;

  final VoidCallback request;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: switch (context.state(enrolStatus)) {
      EnrolSending() || EnrolRetrying() => null,
      EnrolIdle() || EnrolFailed() || Enrolled() => request,
    },
    child: Text(label),
  );
}
