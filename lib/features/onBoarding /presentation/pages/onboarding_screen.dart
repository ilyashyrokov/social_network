import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';
import 'package:social_network/core/ui/text_container/text_container.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:social_network/features/onBoarding%20/presentation/widgets/onboarding_animated_icon.dart';

@RoutePage()
class Onboardingscreen extends StatefulWidget {
  const Onboardingscreen({super.key});

  @override
  State<Onboardingscreen> createState() => _OnboardingscreenState();
}

class _OnboardingscreenState extends State<Onboardingscreen> {
  bool? _isFirstLaunch;

  @override
  void initState() {
    super.initState();
    _checkLaunchStatus();
  }

  Future<void> _checkLaunchStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirst = prefs.getBool('is_first_launch') ?? true;
    if (mounted) {
      setState(() {
        _isFirstLaunch = isFirst;
      });
    }
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_first_launch', false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isFirstLaunch == null) {
      return const Scaffold(backgroundColor: Colors.black);
    }

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (!_isFirstLaunch! && state is AuthUnauthenticated) {
          context.router.replace(const LoginRoute());
        }
      },
      builder: (context, state) {
        final colors = context.colors;
        final bool isDependenciesLoading =
            state is AuthInitial || state is AuthLoading;
        if (!_isFirstLaunch! && isDependenciesLoading) {
          return const Scaffold(backgroundColor: Colors.black);
        }

        return Theme(
          data: AppTheme.dark,
          child: Scaffold(
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/onboardingImage.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 51, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 65),
                            child: Transform.rotate(
                              angle: -math.pi / 56,
                              child: const TextContainer(
                                label: 'SHARE',
                                isOnboarding: true,
                              ),
                            ),
                          ),
                          Transform.rotate(
                            angle: -math.pi / 20,
                            child: const TextContainer(
                              label: 'YOUR TALE',
                              isOnboarding: true,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),

                      // Пока загружаются "зависимости" (проверка токена), показываем лоадер
                      if (isDependenciesLoading)
                        const Center(
                          child: OnboardingAnimatedIcon(
                            assetPath: 'assets/icons/onboarding1.svg',
                          ),
                        ),

                      // Кнопки появляются только когда загрузка завершена и пользователь не авторизован
                      if (state is AuthUnauthenticated) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account?',
                              style: AppTextStyles.body5.copyWith(
                                color: colors.textOnColor,
                              ),
                            ),
                            const SizedBox(width: 4),
                            AppTextButton(
                              onPressed: () {
                                _completeOnboarding();
                                context.router.replace(const LoginRoute());
                              },
                              label: 'Log in',
                              isDisabled: false,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LargeButton(
                          label: 'Create an account',
                          onPressed: () {
                            _completeOnboarding();
                            context.router.replace(const RegistrationRoute());
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
