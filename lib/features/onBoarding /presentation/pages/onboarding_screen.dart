import 'dart:io';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';
import 'package:social_network/features/onBoarding%20/bloc/onboarding_bloc.dart';
import 'package:social_network/features/onBoarding%20/presentation/widgets/android_loading_screen.dart';
import 'package:social_network/features/onBoarding%20/presentation/widgets/text_container.dart';

@RoutePage()
class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingBloc()..add(OnboardingLoadStarted()),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      builder: (context, state) {
        final bool isLoading = state is OnboardingLoading;

        if (isLoading && Platform.isAndroid) {
          return const AndroidLoadingScreen();
        }

        return Theme(
          data: AppTheme.dark,
          child: Builder(
            builder: (context) {
              final colors = context.colors;
              return Scaffold(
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
                                  child: const TextContainer(label: 'SHARE'),
                                ),
                              ),
                              Transform.rotate(
                                angle: -math.pi / 20,
                                child: const TextContainer(label: 'YOUR TALE'),
                              ),
                            ],
                          ),
                          const Spacer(),
                          if (!isLoading) ...[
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
                                context.router.replace(
                                  const RegistrationRoute(),
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
