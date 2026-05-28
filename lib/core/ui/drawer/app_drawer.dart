import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/theme/bloc/theme_bloc.dart';
import 'package:social_network/core/theme/bloc/theme_event.dart';
import 'package:social_network/core/ui/avatar/app_avatar.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_icon_text_button.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';

class AppDrawer extends StatelessWidget {
  final String name;
  final String surname;
  final String? avatarPictureUrl;

  const AppDrawer({
    super.key,
    required this.name,
    required this.surname,
    this.avatarPictureUrl,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final themeMode = context.watch<ThemeBloc>().state.themeMode;
    final isDark = themeMode == ThemeMode.dark;

    return Drawer(
      width: 288,
      backgroundColor: colors.bgPrimary,
      child: Container(
        padding: const EdgeInsets.only(
          top: 80,
          bottom: 41,
          right: 32,
          left: 32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(size: 80, avatarUrl: avatarPictureUrl),
            const SizedBox(height: 12),
            Text('$name $surname', style: AppTextStyles.title4),
            const SizedBox(height: 60),
            AppIconTextButton(
              onPressed: () {
                context.router.navigate(const ProfileRoute());
              },
              label: 'Profile',
              iconPath: 'assets/icons/profileIcon.svg',
            ),
            const SizedBox(height: 33),
            AppIconTextButton(
              onPressed: () {
                context.read<AuthBloc>().add(AuthLogoutRequested());
                context.router.replaceAll([const LoginRoute()]);
              },
              label: 'Exit',
              iconPath: 'assets/icons/exit.svg',
            ),
            const Spacer(),
            AppIconTextButton(
              onPressed: () {
                context.read<ThemeBloc>().add(ThemeToggled());
              },
              label: isDark ? 'Night theme' : 'Light theme',
              iconPath: isDark ? 'assets/icons/moon.svg' : 'assets/icons/Sun.svg',
            ),
          ],
        ),
      ),
    );
  }
}
