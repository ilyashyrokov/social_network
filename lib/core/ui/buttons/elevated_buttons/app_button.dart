import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

enum AppButtonVariant { large, medium, small }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final bool? isDelete;
  final AppButtonVariant variant;

  final Color? backgroundColor;
  final Color? pressedColor;
  final Color? textColor;
  final Color? pressedTextColor;
  final Color? disabledColor;
  final Color? disabledTextColor;
  final Color? deleteColor;
  final Color? deleteTextColor;
  final Size? fixedSize;
  final double? borderRadius;
  final TextStyle? textStyle;
  final double? iconSize;

  const AppButton({
    super.key,
    required this.label,
    required this.variant,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.isDelete,
    this.backgroundColor,
    this.pressedColor,
    this.textColor,
    this.pressedTextColor,
    this.disabledColor,
    this.disabledTextColor,
    this.deleteColor,
    this.deleteTextColor,
    this.fixedSize,
    this.borderRadius,
    this.textStyle,
    this.iconSize,
  });

  factory AppButton.large({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
  }) => AppButton(
    label: label,
    variant: AppButtonVariant.large,
    onPressed: onPressed,
    isLoading: isLoading,
    isDisabled: isDisabled,
  );

  factory AppButton.medium({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool? isDelete,
  }) => AppButton(
    label: label,
    variant: AppButtonVariant.medium,
    onPressed: onPressed,
    isLoading: isLoading,
    isDisabled: isDisabled,
    isDelete: isDelete,
  );

  factory AppButton.small({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
  }) => AppButton(
    label: label,
    variant: AppButtonVariant.small,
    onPressed: onPressed,
    isLoading: isLoading,
    isDisabled: isDisabled,
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final Size defaultSize;
    final double defaultRadius;
    final Color defaultBg;
    final Color defaultPressedBg;
    final Color defaultDisabledBg;
    final Color defaultText;
    final Color? defaultPressedText;
    final double defaultIconSize;

    switch (variant) {
      case AppButtonVariant.large:
        defaultSize = const Size(343, 56);
        defaultRadius = 21;
        defaultBg = colors.primaryInitial;
        defaultPressedBg = colors.primaryPressed;
        defaultDisabledBg = colors.primaryDisabled;
        defaultText = colors.textContrast;
        defaultPressedText = null;
        defaultIconSize = 24;
      case AppButtonVariant.medium:
        defaultSize = const Size(343, 44);
        defaultRadius = 15;
        defaultBg = colors.secondaryInitial;
        defaultPressedBg = colors.secondaryPressed;
        defaultDisabledBg = colors.secondaryDisabled;
        defaultText = isDelete == true
            ? colors.textNegative
            : colors.textAccent;
        defaultPressedText = colors.textContrast;
        defaultIconSize = 24;
      case AppButtonVariant.small:
        defaultSize = const Size(148, 46);
        defaultRadius = 17;
        defaultBg = colors.primaryInitial;
        defaultPressedBg = colors.primaryPressed;
        defaultDisabledBg = colors.primaryDisabled;
        defaultText = colors.textContrast;
        defaultPressedText = null;
        defaultIconSize = 20;
    }

    final bool isActuallyDisabled =
        isDisabled || isLoading || onPressed == null;

    return ElevatedButton(
      onPressed: isActuallyDisabled ? null : onPressed,
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        fixedSize: WidgetStateProperty.all(fixedSize ?? defaultSize),
        padding: WidgetStateProperty.all(EdgeInsets.zero),
        backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return disabledColor ?? defaultDisabledBg;
          }
          if (states.contains(WidgetState.pressed)) {
            return pressedColor ?? defaultPressedBg;
          }
          if (isDelete == true) {
            return deleteColor ?? defaultBg;
          }
          return backgroundColor ?? defaultBg;
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) {
            return disabledTextColor ?? colors.textDisabled;
          }
          if (states.contains(WidgetState.pressed)) {
            return pressedTextColor ??
                defaultPressedText ??
                (textColor ?? defaultText);
          }
          if (isDelete == true) {
            return deleteTextColor ?? colors.textNegative;
          }
          return textColor ?? defaultText;
        }),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? defaultRadius),
          ),
        ),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
      child: isLoading
          ? SvgPicture.asset(
              'assets/icons/loadingIcon.svg',
              width: iconSize ?? defaultIconSize,
              height: iconSize ?? defaultIconSize,
              colorFilter: ColorFilter.mode(
                disabledTextColor ?? colors.textDisabled,
                BlendMode.srcIn,
              ),
            )
          : Text(label, style: (textStyle ?? AppTextStyles.body2)),
    );
  }
}
