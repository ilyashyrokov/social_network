import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class DeleteSwipeButton extends StatelessWidget {
  final VoidCallback? onTap;

  const DeleteSwipeButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Positioned.fill(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(color: colors.negativeUniversal),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/icons/trash.svg', width: 32, height: 32),
              SizedBox(height: 8),
              Text(
                'Delete',
                style: AppTextStyles.body3.copyWith(color: colors.textOnColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
