import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:social_network/features/auth/presentation/widgets/auth_form_widget.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../controllers/auth_controllers.dart';
import '../widgets/auth_bottom_navigation.dart';
import '../widgets/auth_texts.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late AuthControllers _controllers;

  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  bool get _isFormValid => _isEmailValid && _isPasswordValid;

  @override
  void initState() {
    super.initState();
    _controllers = AuthControllers.forLogin();
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _handleLogin() {
    context.read<AuthBloc>().add(
      AuthLoginRequested(
        email: _controllers.email.text,
        password: _controllers.password.text,
      ),
    );
  }

  String _getErrorMessage(String message) {
    return message;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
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
                      title: 'Log in',
                      subtitle: 'You will be able to fully communicate',
                    ),
                    const SizedBox(height: 40),
                    AuthFormWidget(
                      emailController: _controllers.email,
                      passwordController: _controllers.password,
                      onEmailValidated: (isValid) =>
                          setState(() => _isEmailValid = isValid),
                      onPasswordValidated: (isValid) =>
                          setState(() => _isPasswordValid = isValid),
                    ),
                    const SizedBox(height: 174),
                    AuthBottomNavigation(
                      question: 'No account?',
                      buttonLabel: 'Register',
                      onPressed: () =>
                          context.router.replace(const RegistrationRoute()),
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
                                  ? _handleLogin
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
