import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/ui/app_bars/avatar_app_bar.dart';
import 'package:social_network/core/ui/app_bars/navigation_app_bar.dart';
import 'package:social_network/core/ui/drawer/app_drawer.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';

@RoutePage()
class AppScreen extends StatelessWidget {
  const AppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> titles = ['Main', 'Favorites', 'My posts'];
    final List<PageRouteInfo> routes = [
      MainRoute(),
      FavoritesRoute(),
      MyPostsRoute(),
    ];

    return AutoRouter(
      builder: (context, child) {
        final String currentRouteName = context.topRoute.name;

        int activeIndex = 0;
        if (currentRouteName == FavoritesRoute.name) {
          activeIndex = 1;
        } else if (currentRouteName == MyPostsRoute.name) {
          activeIndex = 2;
        }

        return BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            String? username;
            String? avatarUrl;
            String? firstName;
            String? lastName;

            if (state is AuthAuthenticated) {
              username = state.user?.firstName;
              avatarUrl = state.user?.avatarUrl;
              firstName = state.user?.firstName;
              lastName = state.user?.lastName;
            }

            final String appBarLabel = activeIndex == 0
                ? (username != null && username.isNotEmpty
                      ? "Hello $username!"
                      : "Hello!")
                : titles[activeIndex];

            return Scaffold(
              drawer: AppDrawer(
                name: firstName ?? 'Name',
                surname: lastName ?? 'Surname',
                avatarPictureUrl: avatarUrl,
              ),
              drawerEnableOpenDragGesture: false,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(77),
                child: SafeArea(
                  bottom: false,
                  child: AvatarAppBar(label: appBarLabel, avatarUrl: avatarUrl),
                ),
              ),
              body: SafeArea(
                child: Padding(padding: EdgeInsets.only(top: 20), child: child),
              ),
              bottomNavigationBar: NavigationAppBar(
                currentIndex: activeIndex,
                onTap: (index) {
                  context.router.replace(routes[index]);
                },
              ),
            );
          },
        );
      },
    );
  }
}
