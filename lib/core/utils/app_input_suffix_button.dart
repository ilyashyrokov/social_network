import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppInputSuffixIcon extends StatelessWidget {
  final bool disabled;
  final bool isPassword;
  final bool isObscured;
  final bool showSuccess;
  final Color color;
  final VoidCallback onToggleVisibility;

  const AppInputSuffixIcon({
    super.key,
    required this.disabled,
    required this.isPassword,
    required this.isObscured,
    required this.showSuccess,
    required this.color,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    if (disabled) return const SizedBox.shrink();

    final List<Widget> icons = [];

    // Иконка глаза для пароля (20x20)
    if (isPassword) {
      icons.add(
        GestureDetector(
          onTap: onToggleVisibility,
          behavior: HitTestBehavior.opaque,
          child: SvgPicture.asset(
            isObscured ? 'assets/icons/eye.svg' : 'assets/icons/eyeClosed.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ),
      );
    }

    // Галочка (уменьшена до 16x16, чтобы не казалась огромной)
    if (showSuccess) {
      if (icons.isNotEmpty) {
        icons.add(const SizedBox(width: 8));
      }

      icons.add(
        SizedBox(
          width: 20, // Обертка 20x20 для выравнивания с глазом
          height: 20,
          child: Center(
            child: SvgPicture.asset(
              'assets/icons/check.svg',
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(
                context.colors.iconPositive,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      );
    }

    if (icons.isEmpty) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ...icons,
        const SizedBox(width: 12), // Отступ от правого края поля
      ],
    );
  }
}
