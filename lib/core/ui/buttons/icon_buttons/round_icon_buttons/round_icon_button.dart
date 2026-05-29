import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class RoundIconButton extends StatefulWidget {
  final String iconPath;
  final double size;
  final double? iconSize;
  final VoidCallback? onPressed;
  final bool isDisabled;

  const RoundIconButton({
    super.key,
    required this.iconPath,
    this.size = 40.0,
    this.iconSize,
    this.onPressed,
    this.isDisabled = false,
  });

  @override
  State<RoundIconButton> createState() => _RoundIconButtonState();
}

class _RoundIconButtonState extends State<RoundIconButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Color backgroundColor;
    Color iconColor;

    if (widget.isDisabled) {
      backgroundColor = isDark ? colors.secondaryDisabled : colors.primaryDisabled;
      iconColor = colors.iconSecondary;
    } else if (_isPressed) {
      backgroundColor = isDark ? colors.secondaryInitial : colors.primaryPressed;
      iconColor = isDark ? colors.iconAccent : colors.iconContrast;
    } else {
      backgroundColor = isDark ? colors.secondaryPressed : colors.primaryInitial;
      iconColor = colors.iconContrast;
    }

    final double effectiveIconSize = widget.iconSize ?? widget.size * 0.5;

    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: widget.isDisabled ? null : widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            widget.iconPath,
            width: effectiveIconSize,
            height: effectiveIconSize,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }

  void _setPressed(bool pressed) {
    if (widget.isDisabled) return;
    setState(() {
      _isPressed = pressed;
    });
  }
}
