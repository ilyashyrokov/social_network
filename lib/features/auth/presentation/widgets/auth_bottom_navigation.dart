import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';

class AuthBottomNavigation extends StatelessWidget {
  final String question;
  final String buttonLabel;
  final VoidCallback onPressed;

  const AuthBottomNavigation({
    super.key,
    required this.question,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          question,
          style: AppTextStyles.body5.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(width: 4),
        AppTextButton(
          onPressed: onPressed,
          label: buttonLabel,
          isDisabled: false,
        ),
      ],
    );
  }
}
