import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:repcircle/app/router.dart";

class RepCircleApp extends StatelessWidget {
  const RepCircleApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: "RepCircle",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: const Color(0xFF8E6CFF),
      scaffoldBackgroundColor: const Color(0xFF121017),
    ),
    routerConfig: context.state(router, listen: false).config(),
  );
}
