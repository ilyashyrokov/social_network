import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/text_container/text_container.dart';

class EmptyScreenWidget extends StatelessWidget {
  final String label;

  const EmptyScreenWidget({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        SizedBox(height: 182),
        Transform.rotate(
          angle: -math.pi / 56,
          child: const TextContainer(label: 'OOPS'),
        ),
        SizedBox(height: 24),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.body5.copyWith(color: colors.textPrimary),
        ),
      ],
    );
  }
}
