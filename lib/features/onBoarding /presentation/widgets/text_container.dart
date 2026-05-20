import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';

class TextContainer extends StatelessWidget {
  final String label;

  const TextContainer({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.lime100,
      padding: EdgeInsetsGeometry.fromLTRB(20.65, 13.11, 20.64, 13.11),
      child: Text(
        label,
        style: AppTextStyles.title1.copyWith(color: AppColors.grayscale700),
      ),
    );
  }
}
