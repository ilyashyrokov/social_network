// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i5;
import 'package:social_network/features/app_screen/presentation/pages/app_screen.dart'
    as _i1;
import 'package:social_network/features/auth/presentation/pages/login_screen.dart'
    as _i2;
import 'package:social_network/features/auth/presentation/pages/registration_screen.dart'
    as _i4;
import 'package:social_network/features/onBoarding%20/presentation/pages/onboarding_screen.dart'
    as _i3;

/// generated route for
/// [_i1.AppScreen]
class AppRoute extends _i5.PageRouteInfo<void> {
  const AppRoute({List<_i5.PageRouteInfo>? children})
    : super(AppRoute.name, initialChildren: children);

  static const String name = 'AppRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i1.AppScreen();
    },
  );
}

/// generated route for
/// [_i2.LoginScreen]
class LoginRoute extends _i5.PageRouteInfo<void> {
  const LoginRoute({List<_i5.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i2.LoginScreen();
    },
  );
}

/// generated route for
/// [_i3.Onboardingscreen]
class Onboardingscreen extends _i5.PageRouteInfo<void> {
  const Onboardingscreen({List<_i5.PageRouteInfo>? children})
    : super(Onboardingscreen.name, initialChildren: children);

  static const String name = 'Onboardingscreen';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i3.Onboardingscreen();
    },
  );
}

/// generated route for
/// [_i4.RegistrationScreen]
class RegistrationRoute extends _i5.PageRouteInfo<void> {
  const RegistrationRoute({List<_i5.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.RegistrationScreen();
    },
  );
}
