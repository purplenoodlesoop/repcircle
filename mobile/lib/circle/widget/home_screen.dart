import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/frame.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/circle/widget/circle_view.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/enrol/store/invitation.dart";
import "package:repcircle/enrol/widget/create_form.dart";
import "package:repcircle/enrol/widget/join_form.dart";

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.state(enrolStatus);
    final invite = context.state(openInvitation);
    final known = context.state(circles);
    final current = context.state(currentCircle);
    return Frame(
      title: current?.title ?? "RepCircle",
      children: [
        if (invite != null)
          InvitePanel(invite: invite)
        else
          switch (known) {
            CirclesLoading() => const LinearProgressIndicator(),
            CirclesLoaded() when current == null => CreateForm(
              onEnrolled: () {},
            ),
            CirclesLoaded(:final all) => CircleView(circle: current!, all: all),
          },
      ],
    );
  }
}
