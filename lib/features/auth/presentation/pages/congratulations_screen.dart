import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/core/ui/text_container/text_container.dart';

import '../../../../core/theme/app_text_styles.dart';

@RoutePage()
class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.only(top: 240),
          child: Column(
            children: [
              Transform.rotate(
                angle: -math.pi / 60,
                child: TextContainer(label: 'CONGRATS'),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/check-circle.svg'),
                  SizedBox(width: 6),
                  Text(
                    'You have been registered',
                    style: AppTextStyles.body5.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 52),
              LargeButton(
                label: 'Continue',
                onPressed: () {
                  context.router.replaceAll([const AppRoute()]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
