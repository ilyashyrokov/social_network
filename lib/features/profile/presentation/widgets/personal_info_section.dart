import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

class PersonalInfoSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController surnameController;

  const PersonalInfoSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.surnameController,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personal info',
          style: AppTextStyles.body1.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 16),
        AppInput(
          controller: firstNameController,
          labelText: 'First name',
          hintText: 'Enter your first name',
          showValidation: false,
          type: AppInputType.standard,
        ),
        const SizedBox(height: 16),
        AppInput(
          controller: lastNameController,
          labelText: 'Last name',
          hintText: 'Enter your last name',
          showValidation: false,
          type: AppInputType.standard,
        ),
        const SizedBox(height: 16),
        AppInput(
          controller: surnameController,
          labelText: 'Surname',
          hintText: 'Enter your surname',
          showValidation: false,
          type: AppInputType.standard,
        ),
      ],
    );
  }
}
