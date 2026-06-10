// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:social_network/core/data/posts.graphql.dart' as _i14;
import 'package:social_network/features/add_post/presentation/pages/add_post_screen.dart'
    as _i1;
import 'package:social_network/features/app_screen/presentation/pages/app_screen.dart'
    as _i2;
import 'package:social_network/features/auth/presentation/pages/congratulations_screen.dart'
    as _i3;
import 'package:social_network/features/auth/presentation/pages/login_screen.dart'
    as _i6;
import 'package:social_network/features/auth/presentation/pages/registration_screen.dart'
    as _i11;
import 'package:social_network/features/expanded_post/presentation/pages/expanded_post_screen.dart'
    as _i4;
import 'package:social_network/features/favorites/presentation/pages/favorites_screen.dart'
    as _i5;
import 'package:social_network/features/main/presentation/pages/main_screen.dart'
    as _i7;
import 'package:social_network/features/my_posts/presentation/pages/my_posts_screen.dart'
    as _i8;
import 'package:social_network/features/on_boarding/presentation/pages/onboarding_screen.dart'
    as _i9;
import 'package:social_network/features/profile/presentation/pages/profile_screen.dart'
    as _i10;

/// generated route for
/// [_i1.AddPostScreen]
class AddPostRoute extends _i12.PageRouteInfo<void> {
  const AddPostRoute({List<_i12.PageRouteInfo>? children})
    : super(AddPostRoute.name, initialChildren: children);

  static const String name = 'AddPostRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddPostScreen();
    },
  );
}

/// generated route for
/// [_i2.AppScreen]
class AppRoute extends _i12.PageRouteInfo<void> {
  const AppRoute({List<_i12.PageRouteInfo>? children})
    : super(AppRoute.name, initialChildren: children);

  static const String name = 'AppRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppScreen();
    },
  );
}

/// generated route for
/// [_i3.CongratulationsScreen]
class CongratulationsRoute extends _i12.PageRouteInfo<void> {
  const CongratulationsRoute({List<_i12.PageRouteInfo>? children})
    : super(CongratulationsRoute.name, initialChildren: children);

  static const String name = 'CongratulationsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i3.CongratulationsScreen();
    },
  );
}

/// generated route for
/// [_i4.ExpandedPostScreen]
class ExpandedPostRoute extends _i12.PageRouteInfo<ExpandedPostRouteArgs> {
  ExpandedPostRoute({
    _i13.Key? key,
    required String id,
    required String title,
    required String description,
    required String date,
    required String postPictureUrl,
    String? avatarPictureUrl,
    required String authorDisplayName,
    required int likesCount,
    required bool isLiked,
    _i14.Fragment$PostFields? post,
    dynamic Function(bool)? onLikeTap,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         ExpandedPostRoute.name,
         args: ExpandedPostRouteArgs(
           key: key,
           id: id,
           title: title,
           description: description,
           date: date,
           postPictureUrl: postPictureUrl,
           avatarPictureUrl: avatarPictureUrl,
           authorDisplayName: authorDisplayName,
           likesCount: likesCount,
           isLiked: isLiked,
           post: post,
           onLikeTap: onLikeTap,
         ),
         initialChildren: children,
       );

  static const String name = 'ExpandedPostRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpandedPostRouteArgs>();
      return _i4.ExpandedPostScreen(
        key: args.key,
        id: args.id,
        title: args.title,
        description: args.description,
        date: args.date,
        postPictureUrl: args.postPictureUrl,
        avatarPictureUrl: args.avatarPictureUrl,
        authorDisplayName: args.authorDisplayName,
        likesCount: args.likesCount,
        isLiked: args.isLiked,
        post: args.post,
        onLikeTap: args.onLikeTap,
      );
    },
  );
}

class ExpandedPostRouteArgs {
  const ExpandedPostRouteArgs({
    this.key,
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.postPictureUrl,
    this.avatarPictureUrl,
    required this.authorDisplayName,
    required this.likesCount,
    required this.isLiked,
    this.post,
    this.onLikeTap,
  });

  final _i13.Key? key;

  final String id;

  final String title;

  final String description;

  final String date;

  final String postPictureUrl;

  final String? avatarPictureUrl;

  final String authorDisplayName;

  final int likesCount;

  final bool isLiked;

  final _i14.Fragment$PostFields? post;

  final dynamic Function(bool)? onLikeTap;

  @override
  String toString() {
    return 'ExpandedPostRouteArgs{key: $key, id: $id, title: $title, description: $description, date: $date, postPictureUrl: $postPictureUrl, avatarPictureUrl: $avatarPictureUrl, authorDisplayName: $authorDisplayName, likesCount: $likesCount, isLiked: $isLiked, post: $post, onLikeTap: $onLikeTap}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExpandedPostRouteArgs) return false;
    return key == other.key &&
        id == other.id &&
        title == other.title &&
        description == other.description &&
        date == other.date &&
        postPictureUrl == other.postPictureUrl &&
        avatarPictureUrl == other.avatarPictureUrl &&
        authorDisplayName == other.authorDisplayName &&
        likesCount == other.likesCount &&
        isLiked == other.isLiked &&
        post == other.post;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      date.hashCode ^
      postPictureUrl.hashCode ^
      avatarPictureUrl.hashCode ^
      authorDisplayName.hashCode ^
      likesCount.hashCode ^
      isLiked.hashCode ^
      post.hashCode;
}

/// generated route for
/// [_i5.FavoritesScreen]
class FavoritesRoute extends _i12.PageRouteInfo<void> {
  const FavoritesRoute({List<_i12.PageRouteInfo>? children})
    : super(FavoritesRoute.name, initialChildren: children);

  static const String name = 'FavoritesRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i5.FavoritesScreen();
    },
  );
}

/// generated route for
/// [_i6.LoginScreen]
class LoginRoute extends _i12.PageRouteInfo<void> {
  const LoginRoute({List<_i12.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i6.LoginScreen();
    },
  );
}

/// generated route for
/// [_i7.MainScreen]
class MainRoute extends _i12.PageRouteInfo<MainRouteArgs> {
  MainRoute({
    _i13.Key? key,
    String? userName,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         MainRoute.name,
         args: MainRouteArgs(key: key, userName: userName),
         initialChildren: children,
       );

  static const String name = 'MainRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return _i7.MainScreen(key: args.key, userName: args.userName);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key, this.userName});

  final _i13.Key? key;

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
/// [_i8.MyPostsScreen]
class MyPostsRoute extends _i12.PageRouteInfo<void> {
  const MyPostsRoute({List<_i12.PageRouteInfo>? children})
    : super(MyPostsRoute.name, initialChildren: children);

  static const String name = 'MyPostsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.MyPostsScreen();
    },
  );
}

/// generated route for
/// [_i9.Onboardingscreen]
class Onboardingscreen extends _i12.PageRouteInfo<void> {
  const Onboardingscreen({List<_i12.PageRouteInfo>? children})
    : super(Onboardingscreen.name, initialChildren: children);

  static const String name = 'Onboardingscreen';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i9.Onboardingscreen();
    },
  );
}

/// generated route for
/// [_i10.ProfileScreen]
class ProfileRoute extends _i12.PageRouteInfo<void> {
  const ProfileRoute({List<_i12.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i10.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i11.RegistrationScreen]
class RegistrationRoute extends _i12.PageRouteInfo<void> {
  const RegistrationRoute({List<_i12.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.RegistrationScreen();
    },
  );
}
