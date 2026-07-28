import 'package:flutter/material.dart';
import 'package:social_network/core/ui/loaders/rotating_loader.dart';

class BaseAppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final bool isDelete;

  final Size size;
  final double borderRadius;

  final Color backgroundColor;
  final Color pressedColor;
  final Color disabledColor;
  final Color? deletedColor;
  final Color loadingColor;

  final Color textColor;
  final Color pressedTextColor;
  final Color disabledTextColor;
  final Color? deletedTextColor;

  final double iconSize;
  final TextStyle textStyle;

  final String iconPath;

  const BaseAppButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.isLoading,
    required this.isDisabled,
    required this.isDelete,
    required this.size,
    required this.borderRadius,
    required this.backgroundColor,
    required this.pressedColor,
    required this.disabledColor,
    required this.textColor,
    required this.pressedTextColor,
    required this.disabledTextColor,
    required this.iconSize,
    required this.textStyle,
    this.deletedColor,
    this.deletedTextColor,
    this.iconPath = 'assets/icons/loadingIcon.svg',
    required this.loadingColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (isDisabled || isLoading) ? null : onPressed,
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        fixedSize: WidgetStateProperty.all(size),
        padding: WidgetStateProperty.all(EdgeInsets.zero),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (isLoading) {
            return loadingColor;
          }

          if (isDisabled || states.contains(WidgetState.disabled)) {
            return disabledColor;
          }

          if (states.contains(WidgetState.pressed)) {
            return pressedColor;
          }

          return (isDelete && deletedColor != null)
              ? deletedColor!
              : backgroundColor;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (isLoading) {
            return (isDelete && deletedTextColor != null)
                ? deletedTextColor!
                : textColor;
          }

          if (isDisabled || states.contains(WidgetState.disabled)) {
            return disabledTextColor;
          }

          if (states.contains(WidgetState.pressed)) {
            return pressedTextColor;
          }

          return (isDelete && deletedTextColor != null)
              ? deletedTextColor!
              : textColor;
        }),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
      ),
      child: isLoading
          ? RotatingLoader(size: iconSize, assetPath: iconPath)
          : Text(label, style: textStyle),
    );
  }
}
