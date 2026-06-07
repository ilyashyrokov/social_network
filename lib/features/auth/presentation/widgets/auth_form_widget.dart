import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

class AuthFormWidget extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? confirmPasswordController;
  final ValueChanged<bool> onEmailValidated;
  final ValueChanged<bool> onPasswordValidated;
  final ValueChanged<bool>? onConfirmValidated;

  const AuthFormWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.confirmPasswordController,
    required this.onEmailValidated,
    required this.onPasswordValidated,
    this.onConfirmValidated,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppInput(
          type: AppInputType.email,
          controller: emailController,
          onValidated: onEmailValidated,
        ),
        const SizedBox(height: 16),
        AppInput(
          type: AppInputType.password,
          controller: passwordController,
          onValidated: onPasswordValidated,
        ),
        if (confirmPasswordController != null) ...[
          const SizedBox(height: 16),
          AppInput(
            type: AppInputType.passwordConfirm,
            controller: confirmPasswordController!,
            compareController: passwordController,
            onValidated: onConfirmValidated,
          ),
        ],
      ],
    );
  }
}
