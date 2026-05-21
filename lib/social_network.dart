import 'package:flutter/material.dart';
import 'package:social_network/core/router/auto_router_config.dart';
import 'package:social_network/core/theme/app_theme.dart';

final _appRouter = AppRouter();

class SocialNetwork extends StatelessWidget {
  const SocialNetwork({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.config(),
      title: 'Social Network',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
    );
  }
}
