import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network/features/auth/data/repositiories/auth_repository.dart';

import 'auto_router_config.gr.dart';

class AuthGuard extends AutoRouteGuard {
  final AuthRepository authRepository;

  AuthGuard(this.authRepository);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final token = await authRepository.getToken();

    if (token != null) {
      try {
        final user = await authRepository.getCurrentUser();
        if (user != null) {
          resolver.next(true);
          return;
        }
      } catch (e) {
        debugPrint(e.toString());
      }
    }

    await authRepository.logout();
    router.replaceAll([const LoginRoute()]);
    resolver.next(false);
  }
}
