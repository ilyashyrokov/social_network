import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart'; // Импортируем сгенерированные роуты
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

    return AutoTabsRouter(
      routes: [MainRoute(), FavoritesRoute(), MyPostsRoute()],
      transitionBuilder: (context, child, animation) =>
          FadeTransition(opacity: animation, child: child),
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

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
            final String appBarLabel = tabsRouter.activeIndex == 0
                ? (username != null && username.isNotEmpty
                      ? "Hello $username!"
                      : "Hello!")
                : titles[tabsRouter.activeIndex];

            return Scaffold(
              drawer: AppDrawer(
                name: firstName ?? 'Name',
                surname: lastName ?? 'Surname',
                avatarPictureUrl: avatarUrl,
              ),
              drawerEnableOpenDragGesture: false,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(76),
                child: SafeArea(
                  bottom: false,
                  child: AvatarAppBar(label: appBarLabel, avatarUrl: avatarUrl),
                ),
              ),
              body: child,
              bottomNavigationBar: NavigationAppBar(
                currentIndex: tabsRouter.activeIndex,
                onTap: (index) {
                  tabsRouter.setActiveIndex(index);
                },
              ),
            );
          },
        );
      },
    );
  }
}
