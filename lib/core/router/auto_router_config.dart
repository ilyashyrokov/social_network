import 'package:auto_route/auto_route.dart';
import 'package:social_network/core/router/auth_guard.dart';

import '../../features/auth/data/repositories/auth_repository.dart';
import 'auto_router_config.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthRepository authRepository;

  AppRouter(this.authRepository);

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: Onboardingscreen.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: AddPostRoute.page),
    AutoRoute(page: RegistrationRoute.page),
    AutoRoute(page: ExpandedPostRoute.page),
    AutoRoute(page: CongratulationsRoute.page),
    AutoRoute(page: ProfileRoute.page, guards: [AuthGuard(authRepository)]),
    AutoRoute(
      page: AppRoute.page,
      guards: [AuthGuard(authRepository)],
      children: [
        CustomRoute(
          page: MainRoute.page,
          transitionsBuilder: TransitionsBuilders.noTransition,
          duration: Duration(milliseconds: 0),
          initial: true,
        ),
        CustomRoute(
          page: FavoritesRoute.page,
          transitionsBuilder: TransitionsBuilders.noTransition,
          duration: Duration(milliseconds: 0),
        ),
        CustomRoute(
          page: MyPostsRoute.page,
          transitionsBuilder: TransitionsBuilders.noTransition,
          duration: Duration(milliseconds: 0),
        ),
      ],
    ),
  ];
}
