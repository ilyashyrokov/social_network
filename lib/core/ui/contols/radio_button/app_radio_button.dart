import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppRadioButton<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T?>? onChanged;
  final String? label;

  const AppRadioButton({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    super.key,
  });

  bool get _isSelected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final dotColor = isDark ? colors.iconAccent : colors.primaryPressed;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged?.call(value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isSelected ? colors.bgTertiary : Colors.transparent,
              border: _isSelected
                  ? null
                  : Border.all(color: AppColors.grayscale400, width: 1),
            ),
            child: _isSelected
                ? Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          if (label != null) ...[
            const SizedBox(width: 8),
            Text(
              label!,
              style: AppTextStyles.body5.copyWith(color: colors.textPrimary),
            ),
          ],
        ],
      ),
    );
  }
}

class AppRadioSelector<T> extends StatelessWidget {
  final T value1;
  final String label1;
  final T value2;
  final String label2;
  final T groupValue;
  final ValueChanged<T?> onChanged;

  const AppRadioSelector({
    required this.value1,
    required this.label1,
    required this.value2,
    required this.label2,
    required this.groupValue,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppRadioButton<T>(
          value: value1,
          groupValue: groupValue,
          onChanged: onChanged,
          label: label1,
        ),
        const SizedBox(height: 18),
        AppRadioButton<T>(
          value: value2,
          groupValue: groupValue,
          onChanged: onChanged,
          label: label2,
        ),
      ],
    );
  }
}
