import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/base_app_button.dart';

class MediumButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final bool isDelete;

  const MediumButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.isDelete = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BaseAppButton(
      label: label,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isDelete: isDelete,

      size: const Size(343, 44),
      borderRadius: 15,

      backgroundColor: colors.secondaryInitial,
      pressedColor: colors.secondaryPressed,
      disabledColor: colors.secondaryDisabled,
      deletedColor: colors.secondaryInitial,
      loadingColor: colors.secondaryLoading,

      textColor: colors.textAccent,
      pressedTextColor: colors.textContrast,
      disabledTextColor: colors.textDisabled,
      deletedTextColor: colors.textNegative,

      iconSize: 24,
      textStyle: AppTextStyles.body2,

      iconPath: 'assets/icons/darkLoadingIcon.svg',
    );
  }
}
