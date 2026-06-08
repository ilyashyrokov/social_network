// lib/core/router/auth_guard.dart

import 'package:auto_route/auto_route.dart';

import '../../features/auth/data/repositories/auth_repository.dart';
import 'auto_router_config.gr.dart';

class AuthGuard extends AutoRouteGuard {
  final AuthRepository authRepository;

  AuthGuard(this.authRepository);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final token = await authRepository.getToken();

    if (token != null) {
      resolver.next(true);
    } else {
      router.replaceAll([const LoginRoute()]);
      resolver.next(false);
    }
  }
}
