import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class TextContainer extends StatelessWidget {
  final String label;
  final bool isOnboarding;

  const TextContainer({
    super.key,
    required this.label,
    this.isOnboarding = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      color: isOnboarding ? AppColors.lime250 : colors.primaryInitial,

      padding: EdgeInsetsGeometry.fromLTRB(20.65, 13.11, 20.64, 13.11),
      child: Text(
        label,
        style: AppTextStyles.title1.copyWith(
          color: isOnboarding ? colors.textContrast : AppColors.grayscale100,
        ),
      ),
    );
  }
}
