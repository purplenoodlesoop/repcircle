import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/model/invite_link.dart";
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
