import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/store/drafts.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/enrol/widget/enrol_status_view.dart";

class CreateForm extends StatelessWidget {
  const CreateForm({super.key, required this.onEnrolled});

  final VoidCallback onEnrolled;

  Future<void> _submit(BuildContext context, Drafts form) async {
    await context.fire(
      enrolRequested,
      EnrolRequest.create(
        name: form.name.text.trim(),
        nickname: form.nickname.text.trim(),
        timezone: form.timezone.text.trim(),
      ),
    );
    if (context.mounted &&
        context.state(enrolStatus, listen: false) is Enrolled) {
      onEnrolled();
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = context.state(drafts);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        TextField(
          controller: form.name,
          maxLength: 40,
          decoration: const InputDecoration(labelText: "Circle name"),
        ),
        TextField(
          controller: form.nickname,
          maxLength: 24,
          decoration: const InputDecoration(labelText: "Your nickname"),
        ),
        TextField(
          controller: form.timezone,
          decoration: const InputDecoration(labelText: "Timezone"),
        ),
        const EnrolStatusView(),
        SubmitButton(
          label: "Create circle",
          request: () => _submit(context, form),
        ),
      ],
    );
  }
}
