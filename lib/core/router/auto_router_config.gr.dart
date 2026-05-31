// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i10;
import 'package:flutter/material.dart' as _i11;
import 'package:social_network/features/add_post/presentation/pages/add_post_screen.dart'
    as _i1;
import 'package:social_network/features/app_screen/presentation/pages/app_screen.dart'
    as _i2;
import 'package:social_network/features/auth/presentation/pages/congratulations_screen.dart'
    as _i3;
import 'package:social_network/features/auth/presentation/pages/login_screen.dart'
    as _i4;
import 'package:social_network/features/auth/presentation/pages/registration_screen.dart'
    as _i9;
import 'package:social_network/features/main/presentation/pages/main_screen.dart'
    as _i5;
import 'package:social_network/features/my_posts/presentation/pages/my_posts_screen.dart'
    as _i6;
import 'package:social_network/features/onBoarding%20/presentation/pages/onboarding_screen.dart'
    as _i7;
import 'package:social_network/features/profile/presentation/pages/profile_screen.dart'
    as _i8;

/// generated route for
/// [_i1.AddPostScreen]
class AddPostRoute extends _i10.PageRouteInfo<void> {
  const AddPostRoute({List<_i10.PageRouteInfo>? children})
    : super(AddPostRoute.name, initialChildren: children);

  static const String name = 'AddPostRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddPostScreen();
    },
  );
}

/// generated route for
/// [_i2.AppScreen]
class AppRoute extends _i10.PageRouteInfo<void> {
  const AppRoute({List<_i10.PageRouteInfo>? children})
    : super(AppRoute.name, initialChildren: children);

  static const String name = 'AppRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppScreen();
    },
  );
}

/// generated route for
/// [_i3.CongratulationsScreen]
class CongratulationsRoute extends _i10.PageRouteInfo<void> {
  const CongratulationsRoute({List<_i10.PageRouteInfo>? children})
    : super(CongratulationsRoute.name, initialChildren: children);

  static const String name = 'CongratulationsRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i3.CongratulationsScreen();
    },
  );
}

/// generated route for
/// [_i4.LoginScreen]
class LoginRoute extends _i10.PageRouteInfo<void> {
  const LoginRoute({List<_i10.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i4.LoginScreen();
    },
  );
}

/// generated route for
/// [_i5.MainScreen]
class MainRoute extends _i10.PageRouteInfo<MainRouteArgs> {
  MainRoute({
    _i11.Key? key,
    String? userName,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         MainRoute.name,
         args: MainRouteArgs(key: key, userName: userName),
         initialChildren: children,
       );

  static const String name = 'MainRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return _i5.MainScreen(key: args.key, userName: args.userName);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key, this.userName});

  final _i11.Key? key;

  final String? userName;

  @override
  String toString() {
    return 'MainRouteArgs{key: $key, userName: $userName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MainRouteArgs) return false;
    return key == other.key && userName == other.userName;
  }

  @override
  int get hashCode => key.hashCode ^ userName.hashCode;
}

/// generated route for
/// [_i6.MyPostsScreen]
class MyPostsRoute extends _i10.PageRouteInfo<void> {
  const MyPostsRoute({List<_i10.PageRouteInfo>? children})
    : super(MyPostsRoute.name, initialChildren: children);

  static const String name = 'MyPostsRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i6.MyPostsScreen();
    },
  );
}

/// generated route for
/// [_i7.Onboardingscreen]
class Onboardingscreen extends _i10.PageRouteInfo<void> {
  const Onboardingscreen({List<_i10.PageRouteInfo>? children})
    : super(Onboardingscreen.name, initialChildren: children);

  static const String name = 'Onboardingscreen';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i7.Onboardingscreen();
    },
  );
}

/// generated route for
/// [_i8.ProfileScreen]
class ProfileRoute extends _i10.PageRouteInfo<void> {
  const ProfileRoute({List<_i10.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i8.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i9.RegistrationScreen]
class RegistrationRoute extends _i10.PageRouteInfo<void> {
  const RegistrationRoute({List<_i10.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i9.RegistrationScreen();
    },
  );
}
