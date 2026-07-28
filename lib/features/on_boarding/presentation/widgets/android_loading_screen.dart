import 'package:flutter/material.dart';
import 'onboarding_animated_icon.dart';

class AndroidLoadingScreen extends StatelessWidget {
  const AndroidLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: OnboardingAnimatedIcon(
          assetPath: 'assets/icons/onboarding1.svg',
        ),
      ),
    );
  }
}
