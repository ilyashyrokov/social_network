// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i9;
import 'package:flutter/material.dart' as _i10;
import 'package:social_network/features/add_post/presentation/pages/add_post_screen.dart'
    as _i1;
import 'package:social_network/features/app_screen/presentation/pages/app_screen.dart'
    as _i2;
import 'package:social_network/features/auth/presentation/pages/login_screen.dart'
    as _i3;
import 'package:social_network/features/auth/presentation/pages/registration_screen.dart'
    as _i8;
import 'package:social_network/features/main/presentation/pages/main_screen.dart'
    as _i4;
import 'package:social_network/features/my_posts/presentation/pages/my_posts_screen.dart'
    as _i5;
import 'package:social_network/features/onBoarding%20/presentation/pages/onboarding_screen.dart'
    as _i6;
import 'package:social_network/features/profile/presentation/pages/profile_screen.dart'
    as _i7;

/// generated route for
/// [_i1.AddPostScreen]
class AddPostRoute extends _i9.PageRouteInfo<void> {
  const AddPostRoute({List<_i9.PageRouteInfo>? children})
    : super(AddPostRoute.name, initialChildren: children);

  static const String name = 'AddPostRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddPostScreen();
    },
  );
}

/// generated route for
/// [_i2.AppScreen]
class AppRoute extends _i9.PageRouteInfo<void> {
  const AppRoute({List<_i9.PageRouteInfo>? children})
    : super(AppRoute.name, initialChildren: children);

  static const String name = 'AppRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppScreen();
    },
  );
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i9.PageRouteInfo<void> {
  const LoginRoute({List<_i9.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i3.LoginScreen();
    },
  );
}

/// generated route for
/// [_i4.MainScreen]
class MainRoute extends _i9.PageRouteInfo<MainRouteArgs> {
  MainRoute({
    _i10.Key? key,
    String? userName,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         MainRoute.name,
         args: MainRouteArgs(key: key, userName: userName),
         initialChildren: children,
       );

  static const String name = 'MainRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return _i4.MainScreen(key: args.key, userName: args.userName);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key, this.userName});

  final _i10.Key? key;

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
/// [_i5.MyPostsScreen]
class MyPostsRoute extends _i9.PageRouteInfo<void> {
  const MyPostsRoute({List<_i9.PageRouteInfo>? children})
    : super(MyPostsRoute.name, initialChildren: children);

  static const String name = 'MyPostsRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i5.MyPostsScreen();
    },
  );
}

/// generated route for
/// [_i6.Onboardingscreen]
class Onboardingscreen extends _i9.PageRouteInfo<void> {
  const Onboardingscreen({List<_i9.PageRouteInfo>? children})
    : super(Onboardingscreen.name, initialChildren: children);

  static const String name = 'Onboardingscreen';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i6.Onboardingscreen();
    },
  );
}

/// generated route for
/// [_i7.ProfileScreen]
class ProfileRoute extends _i9.PageRouteInfo<void> {
  const ProfileRoute({List<_i9.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i7.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i8.RegistrationScreen]
class RegistrationRoute extends _i9.PageRouteInfo<void> {
  const RegistrationRoute({List<_i9.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i8.RegistrationScreen();
    },
  );
}
