import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppIconTextButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final Color? labelColor;
  final Color? pressedLabelColor;
  final Color? disabledLabelColor;
  final bool? isDisabled;
  final String iconPath;

  const AppIconTextButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.labelColor,
    this.isDisabled = false,
    this.pressedLabelColor,
    this.disabledLabelColor,
    required this.iconPath,
  });

  @override
  State<AppIconTextButton> createState() => _AppIconTextButtonState();
}

class _AppIconTextButtonState extends State<AppIconTextButton> {
  bool isPressed = false;

  Color getCurrentColor() {
    final colors = context.colors;

    if (widget.isDisabled == true) {
      return widget.disabledLabelColor ?? colors.textButtonDisabled;
    }

    if (isPressed) {
      return widget.pressedLabelColor ?? colors.textButtonPressed;
    }

    return widget.labelColor ?? colors.textButtonInitial;
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = getCurrentColor();

    return TextButton(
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
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            widget.iconPath,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(currentColor, BlendMode.srcIn),
          ),
          const SizedBox(width: 8),
          Text(
            widget.label,
            style: AppTextStyles.body2.copyWith(color: currentColor),
          ),
        ],
      ),
    );
  }
}
