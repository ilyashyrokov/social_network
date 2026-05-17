import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/base_app_button.dart';

class SmallButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;

  const SmallButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isLight = Theme
        .of(context)
        .brightness == Brightness.light;

    return BaseAppButton(
      label: label,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isDelete: false,

      size: const Size(148, 46),
      borderRadius: 17,

      backgroundColor: colors.primaryInitial,
      pressedColor: colors.primaryPressed,
      disabledColor: colors.primaryDisabled,
      loadingColor: colors.primaryLoading,

      textColor: isLight ? colors.textContrast : colors.textAccent,
      pressedTextColor: colors.textContrast,
      disabledTextColor: colors.textDisabled,

      iconSize: 20,
      textStyle: AppTextStyles.body2,
    );
  }
}
