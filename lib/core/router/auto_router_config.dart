import 'package:auto_route/auto_route.dart';

import 'auto_router_config.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: Onboardingscreen.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: RegistrationRoute.page),
    AutoRoute(page: AppRoute.page, initial: true),
  ];
}
