import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppTextButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final Color? labelColor;
  final Color? pressedLabelColor;
  final Color? disabledLabelColor;
  final bool? isDisabled;

  const AppTextButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.labelColor,
    this.isDisabled = false,
    this.pressedLabelColor,
    this.disabledLabelColor,
  });

  @override
  State<AppTextButton> createState() => _AppTextButtonState();
}

class _AppTextButtonState extends State<AppTextButton> {
  bool isPressed = false;

  Color getCurrentColor() {
    final colors = context.colors;

    if (widget.isDisabled == true) {
      return widget.disabledLabelColor ?? colors.textButtonAccentDisabled;
    }

    if (isPressed) {
      return widget.pressedLabelColor ?? colors.textButtonAccentPressed;
    }

    return widget.labelColor ?? colors.textButtonAccentInitial;
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = getCurrentColor();

    return Container(
      padding: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: currentColor, width: 1.0)),
      ),
      child: TextButton(
        onPressed: widget.isDisabled == true
            ? null
            : () {
                setState(() {
                  isPressed = true;
                });
                widget.onPressed();
                Future.delayed(Duration(milliseconds: 200), () {
                  if (mounted) {
                    setState(() {
                      isPressed = false;
                    });
                  }
                });
              },
        style:
            TextButton.styleFrom(
              foregroundColor: currentColor,
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 0),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.pressed)) {
                  return Colors.transparent;
                }
                return null;
              }),
            ),
        child: Text(
          widget.label,
          style: AppTextStyles.body2.copyWith(color: currentColor),
        ),
      ),
    );
  }
}
