import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

import '../../theme/bloc/theme_bloc.dart';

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
    final themeMode = context.watch<ThemeBloc>().state.themeMode;
    final isDark = themeMode == ThemeMode.dark;
    final colors = context.colors;
    return Container(
      color: isOnboarding
          ? AppColors.lime250
          : isDark
          ? colors.primaryPressed
          : colors.primaryInitial,

      padding: EdgeInsetsGeometry.fromLTRB(20.65, 13.11, 20.64, 13.11),
      child: Text(
        label,
        style: AppTextStyles.title1.copyWith(
          color: isOnboarding
              ? colors.textContrast
              : isDark
              ? colors.textContrast
              : AppColors.grayscale100,
        ),
      ),
    );
  }
}
