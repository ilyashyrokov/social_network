import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/data/repositories/s3_repository.dart';
import 'package:social_network/core/network/graphql_client.dart';
import 'package:social_network/core/router/auto_router_config.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_theme.dart';
import 'package:social_network/core/theme/bloc/theme_state.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:social_network/features/profile/data/repositories/profile_repository.dart';
import 'package:social_network/features/profile/presentation/bloc/profile_bloc.dart';

import 'core/theme/bloc/theme_bloc.dart';
import 'features/auth/data/repositories/auth_repository.dart';

class SocialNetwork extends StatefulWidget {
  final ThemeMode initialThemeMode;

  const SocialNetwork({super.key, required this.initialThemeMode});

  @override
  State<SocialNetwork> createState() => _SocialNetworkState();
}

class _SocialNetworkState extends State<SocialNetwork> {
  late final AuthRepository _authRepository;
  late final ProfileRepository _profileRepository;
  late final S3Repository _s3Repository;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _authRepository = AuthRepository(GraphqlClient.client);
    _profileRepository = ProfileRepository(GraphqlClient.client);
    _s3Repository = S3Repository();
    _appRouter = AppRouter(_authRepository);
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _authRepository),
        RepositoryProvider.value(value: _profileRepository),
        RepositoryProvider.value(value: _s3Repository),
        RepositoryProvider(
          create: (context) => PostsRepository(GraphqlClient.client),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthBloc(_authRepository)..add(AuthCheckStatusRequested()),
          ),
          BlocProvider(
            create: (context) => ProfileBloc(_profileRepository, _s3Repository),
          ),
          BlocProvider(create: (context) => ThemeBloc(widget.initialThemeMode)),
        ],
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            final currentRoute = _appRouter.current.name;

            if (state is AuthAuthenticated) {
              if (currentRoute == LoginRoute.name ||
                  currentRoute == RegistrationRoute.name ||
                  currentRoute == Onboardingscreen.name) {
                _appRouter.replaceAll([const AppRoute()]);
              }
            } else if (state is AuthUnauthenticated) {
              if (currentRoute != LoginRoute.name &&
                  currentRoute != Onboardingscreen.name) {
                _appRouter.replaceAll([const LoginRoute()]);
              }
            }
          },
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
      ),
    );
  }
}
