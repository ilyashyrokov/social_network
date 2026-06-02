import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';

import '../../../../core/enums/app_input_type.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  bool get _isFormValid => _isEmailValid && _isPasswordValid;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        backgroundColor: colors.bgPrimary,
        body: SafeArea(
          child: Padding(
            padding: AppDimensions.authScreenPadding,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Log in',
                      style: AppTextStyles.title3.copyWith(
                        color: colors.textAccent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'You will be able to fully communicate',
                      style: AppTextStyles.body5.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 40),
                    AppInput(
                      type: AppInputType.email,
                      controller: _emailController,
                      onValidated: (isValid) {
                        setState(() {
                          _isEmailValid = isValid;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    AppInput(
                      type: AppInputType.password,
                      controller: _passwordController,
                      onValidated: (isValid) {
                        setState(() {
                          _isPasswordValid = isValid;
                        });
                      },
                    ),
                    const SizedBox(height: 174),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No account?',
                          style: AppTextStyles.body5.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        AppTextButton(
                          onPressed: () {
                            context.router.replace(const RegistrationRoute());
                          },
                          label: 'Register',
                          isDisabled: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return LargeButton(
                            label: 'Continue',
                            isLoading: state is AuthLoading,
                            onPressed: _isFormValid && state is! AuthLoading
                                ? () {
                                    context.read<AuthBloc>().add(
                                      AuthLoginRequested(
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      ),
                                    );
                                  }
                                : null,
                            isDisabled: !_isFormValid || state is AuthLoading,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
