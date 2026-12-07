import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:repcircle/circle/widget/home_screen.dart";
import "package:repcircle/enrol/widget/create_screen.dart";

part "router.gr.dart";

@AutoRouterConfig()
final class AppRouter extends RootStackRouter {
  AppRouter();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page, path: "/", initial: true),
    AutoRoute(page: CreateRoute.page, path: "/new"),
  ];
}

final router = Store<AppRouter>.accum((_) => AppRouter(), debugLabel: "router");
