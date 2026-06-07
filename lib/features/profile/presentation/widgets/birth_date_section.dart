import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

import '../../../../core/enums/app_input_type.dart';

class BirthDateSection extends StatelessWidget {
  final TextEditingController controller;
  final DateTime? selectedDate;
  final VoidCallback onDateTap;

  const BirthDateSection({
    super.key,
    required this.controller,
    required this.selectedDate,
    required this.onDateTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date of birth',
          style: AppTextStyles.body1.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 18),
        AppInput(
          controller: controller,
          labelText: 'B-day',
          hintText: 'Enter B-day',
          showValidation: false,
          readOnly: true,
          onTap: onDateTap,
          type: AppInputType.standard,
        ),
      ],
    );
  }
}
