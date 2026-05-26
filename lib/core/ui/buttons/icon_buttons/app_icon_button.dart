import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppIconButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String iconPath;
  final double? size;
  final Color? color;
  final Color? pressedColor;
  final Color? disabledColor;
  final bool isDisabled;

  const AppIconButton({
    super.key,
    required this.onPressed,
    required this.iconPath,
    this.size,
    this.color,
    this.pressedColor,
    this.disabledColor,
    this.isDisabled = false,
  });

  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

class _AppIconButtonState extends State<AppIconButton> {
  bool isPressed = false;

  Color getCurrentColor() {
    final colors = context.colors;

    if (widget.isDisabled) {
      return widget.disabledColor ?? colors.iconTertiary;
    }

    if (isPressed) {
      return widget.pressedColor ?? colors.iconAccent;
    }

    return widget.color ?? colors.iconPrimary;
  }

  void handlePress() {
    if (widget.isDisabled) return;

    setState(() {
      isPressed = true;
    });

    widget.onPressed();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          isPressed = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: handlePress,
      padding: EdgeInsets.zero,

      // Нормальная область нажатия
      constraints: const BoxConstraints(minWidth: 40, minHeight: 40),

      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ).copyWith(overlayColor: WidgetStateProperty.all(Colors.transparent)),

      icon: SvgPicture.asset(
        widget.iconPath,
        width: widget.size ?? 20,
        height: widget.size ?? 20,

        // ВАЖНО: применение цвета к SVG
        colorFilter: ColorFilter.mode(getCurrentColor(), BlendMode.srcIn),
      ),
    );
  }
}
