import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/app.dart";

void main() =>
    runApp(Caffeine(scopeFactory: (_) => Scope(), child: const RepCircleApp()));
