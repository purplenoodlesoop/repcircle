import "dart:async";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:qr_flutter/qr_flutter.dart";
import "package:repcircle/app/failure_view.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/circle/model/rotation.dart";
import "package:repcircle/circle/store/rotation.dart";
import "package:repcircle/enrol/model/invite_link.dart";

class InviteCard extends StatelessWidget {
  const InviteCard({super.key, required this.circle});

  final Circle circle;

  Future<void> _copy(BuildContext context, String link) async {
    await Clipboard.setData(ClipboardData(text: link));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Invite link copied")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final link = InviteLink(code: circle.invite).at(Uri.base.origin);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 12,
          children: [
            const Text("Invite friends"),
            if (circle.invite.isEmpty)
              const Text("Ask the creator for the current invite link")
            else ...[
              ColoredBox(
                color: Colors.white,
                child: QrImageView(data: link, size: 220),
              ),
              SelectableText(link),
              FilledButton.tonal(
                onPressed: () => _copy(context, link),
                child: const Text("Copy link"),
              ),
            ],
            if (circle.creator) const _Rotate(),
          ],
        ),
      ),
    );
  }
}

class _Rotate extends StatelessWidget {
  const _Rotate();

  @override
  Widget build(BuildContext context) {
    final state = context.state(rotation);
    return Column(
      children: [
        TextButton(
          onPressed: switch (state) {
            Rotating() || RotationRetrying() => null,
            RotationIdle() || RotationFailed() => () => unawaited(
              context.fire(rotateRequested, null),
            ),
          },
          child: const Text("Rotate invite"),
        ),
        switch (state) {
          RotationIdle() => const SizedBox.shrink(),
          Rotating() => const LinearProgressIndicator(),
          RotationRetrying(:final failure) ||
          RotationFailed(:final failure) => FailureView(failure: failure),
        },
      ],
    );
  }
}
