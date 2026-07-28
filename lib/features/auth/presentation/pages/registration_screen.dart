import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../controllers/auth_controllers.dart';
import '../widgets/auth_bottom_navigation.dart';
import '../widgets/auth_form_widget.dart';
import '../widgets/auth_texts.dart';

@RoutePage()
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  late AuthControllers _controllers;

  bool _isEmailValid = false;
  bool _isPasswordValid = false;
  bool _isConfirmValid = false;

  bool get _isFormValid => _isEmailValid && _isPasswordValid && _isConfirmValid;

  @override
  void initState() {
    super.initState();
    _controllers = AuthControllers.forRegistration();
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _handleRegistration() {
    context.read<AuthBloc>().add(
      AuthRegistrationRequested(
        email: _controllers.email.text,
        password: _controllers.password.text,
        passwordConfirm: _controllers.confirmPassword!.text,
      ),
    );
  }

  String _getErrorMessage(String message) {
    if (message.contains('password too weak')) {
      return 'Password is too weak';
    }
    return message;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthRegistered) {
          context.router.replaceAll([const CongratulationsRoute()]);
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(_getErrorMessage(state.message))),
          );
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
                    const AuthTexts(
                      title: 'Join us',
                      subtitle: 'You will be able to fully communicate',
                    ),
                    const SizedBox(height: 40),
                    AuthFormWidget(
                      emailController: _controllers.email,
                      passwordController: _controllers.password,
                      confirmPasswordController: _controllers.confirmPassword,
                      onEmailValidated: (isValid) =>
                          setState(() => _isEmailValid = isValid),
                      onPasswordValidated: (isValid) =>
                          setState(() => _isPasswordValid = isValid),
                      onConfirmValidated: (isValid) =>
                          setState(() => _isConfirmValid = isValid),
                    ),
                    const SizedBox(height: 91),
                    AuthBottomNavigation(
                      question: 'Already have an account?',
                      buttonLabel: 'Log in',
                      onPressed: () =>
                          context.router.replace(const LoginRoute()),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        child: BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return LargeButton(
                              label: 'Continue',
                              isLoading: state is AuthLoading,
                              onPressed: _isFormValid && state is! AuthLoading
                                  ? _handleRegistration
                                  : null,
                              isDisabled: !_isFormValid || state is AuthLoading,
                            );
                          },
                        ),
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
