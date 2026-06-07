import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AuthTexts extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthTexts({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: AppTextStyles.title3.copyWith(color: colors.textAccent),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: AppTextStyles.body5.copyWith(color: colors.textPrimary),
        ),
      ],
    );
  }
}
