import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:repcircle/app/frame.dart";
import "package:repcircle/enrol/widget/create_form.dart";

@RoutePage()
class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) => Frame(
    title: "New circle",
    children: [CreateForm(onEnrolled: () => context.router.maybePop())],
  );
}
