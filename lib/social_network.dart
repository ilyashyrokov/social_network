import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/network/graphql_client.dart';
import 'package:social_network/core/router/auto_router_config.dart';
import 'package:social_network/core/theme/app_theme.dart';
import 'package:social_network/core/theme/bloc/theme_state.dart';
import 'package:social_network/features/auth/data/repositiories/auth_repository.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';

import 'core/theme/bloc/theme_bloc.dart';

final _appRouter = AppRouter();

class SocialNetwork extends StatelessWidget {
  const SocialNetwork({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => AuthRepository(GraphqlClient.client),
        ),
        RepositoryProvider(
          create: (context) => PostsRepository(GraphqlClient.client),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthBloc(context.read<AuthRepository>())
                  ..add(AuthCheckStatusRequested()),
          ),
          BlocProvider(create: (context) => ThemeBloc()),
        ],
        child: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              routerConfig: _appRouter.config(),
              title: 'Social Network',
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,

              themeMode: state.themeMode,
            );
          },
        ),
      ),
    );
  }
}
