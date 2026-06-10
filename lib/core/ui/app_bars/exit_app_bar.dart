import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';

class ExitAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget actionButton;
  final VoidCallback? onBackClick;

  const ExitAppBar({
    super.key,
    required this.title,
    required this.actionButton,
    this.onBackClick,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppBar(
      title: Text(
        title,
        style: AppTextStyles.headline1.copyWith(color: colors.textPrimary),
      ),
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: AppIconButton(
          onPressed: () {
            onBackClick != null ? onBackClick!() : context.router.pop();
          },
          iconPath: 'assets/icons/arrow.svg',
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: actionButton,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
