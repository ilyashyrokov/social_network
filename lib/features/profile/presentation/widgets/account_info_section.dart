import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

class AccountInfoSection extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController countryController;

  const AccountInfoSection({
    super.key,
    required this.emailController,
    required this.phoneController,
    required this.countryController,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account info',
          style: AppTextStyles.body1.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 18),
        AppInput(
          controller: emailController,
          type: AppInputType.email,
          labelText: 'Email',
          showValidation: false,
          hintText: 'Enter your email',
        ),
        const SizedBox(height: 18),
        AppInput(
          controller: phoneController,
          showValidation: false,
          type: AppInputType.phone,
        ),
        const SizedBox(height: 18),
        AppInput(
          controller: countryController,
          type: AppInputType.standard,
          labelText: 'Country',
          showValidation: false,
          hintText: 'Enter your country',
        ),
      ],
    );
  }
}
