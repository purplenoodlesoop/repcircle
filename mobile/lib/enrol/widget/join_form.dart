import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/app/failure_view.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/model/invite_link.dart";
import "package:repcircle/enrol/model/invite_resolution.dart";
import "package:repcircle/enrol/store/drafts.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/enrol/store/invitation.dart";
import "package:repcircle/enrol/widget/enrol_status_view.dart";

class JoinForm extends StatelessWidget {
  const JoinForm({super.key, required this.invite});

  final InviteLink invite;

  @override
  Widget build(BuildContext context) {
    final form = context.state(drafts);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        const Text("You were invited to a circle. Pick a nickname to join."),
        TextField(
          controller: form.nickname,
          maxLength: 24,
          decoration: const InputDecoration(labelText: "Your nickname"),
        ),
        const EnrolStatusView(),
        SubmitButton(
          label: "Join circle",
          request: () => context.fire(
            enrolRequested,
            EnrolRequest.join(
              invite: invite.code,
              nickname: form.nickname.text.trim(),
            ),
          ),
        ),
        TextButton(
          onPressed: () => context.fire(invitationDismissed, null),
          child: const Text("Not now"),
        ),
      ],
    );
  }
}

class InvitePanel extends StatelessWidget {
  const InvitePanel({super.key, required this.invite});

  final InviteLink invite;

  @override
  Widget build(BuildContext context) =>
      switch (context.state(inviteResolution)) {
        InviteJoinable(:final code) when code == invite.code => JoinForm(
          invite: invite,
        ),
        InviteUnknown() => const _InviteGone(),
        InviteFailed(:final failure) => _InviteTrouble(failure: failure),
        InviteRetrying(:final failure) => _InviteChecking(failure: failure),
        InviteNone() ||
        InviteChecking() ||
        InviteJoinable() ||
        InviteHeld() => const _InviteChecking(failure: null),
      };
}

class _InviteChecking extends StatelessWidget {
  const _InviteChecking({required this.failure});

  final Failure? failure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: [
      const Text("Checking the invite..."),
      const LinearProgressIndicator(),
      if (failure case final Failure shown) FailureView(failure: shown),
    ],
  );
}

class _InviteGone extends StatelessWidget {
  const _InviteGone();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: [
      const Text("This invite is no longer valid. Ask for a new link."),
      TextButton(
        onPressed: () => context.fire(invitationDismissed, null),
        child: const Text("Not now"),
      ),
    ],
  );
}

class _InviteTrouble extends StatelessWidget {
  const _InviteTrouble({required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: [
      FailureView(failure: failure),
      TextButton(
        onPressed: () => context.fire(invitationDismissed, null),
        child: const Text("Not now"),
      ),
    ],
  );
}
