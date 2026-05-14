import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';

class LargeButton extends StatefulWidget {
  final String label;
  final bool isDisabled;
  final bool isLoading;
  final Color? textColor;
  final Color? backgroundColor;
  final VoidCallback onPressed;

  const LargeButton({
    super.key,
    required this.label,
    required this.isDisabled,
    required this.isLoading,
    this.textColor,
    this.backgroundColor,
    required this.onPressed,
  });

  @override
  State<LargeButton> createState() => _LargeButtonState();
}

class _LargeButtonState extends State<LargeButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isDisabled ? null : widget.onPressed,
      style: ButtonStyle(
        fixedSize: WidgetStatePropertyAll(Size(
          343, 56
        ),),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(21)),
        ),
        elevation: WidgetStateProperty.all(0),
        backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.pressed)) {
            return AppColors.lime500;
          } else if (states.contains(WidgetState.disabled)) {
            return AppColors.grayscale200;
          }
          return AppColors.lime250;
        }),
      ),
      child: Text(
        widget.label,
        style: AppTextStyles.body2.copyWith(color: widget.textColor),
      ),
    );
  }
}
