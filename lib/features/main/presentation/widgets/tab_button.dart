import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_colors.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class TabButton extends StatefulWidget {
  final String firstTabLabel;
  final String secondTabLabel;
  final Function(int) onTabChanged;
  final int initialIndex;

  const TabButton({
    super.key,
    required this.firstTabLabel,
    required this.secondTabLabel,
    required this.onTabChanged,
    this.initialIndex = 0,
  });

  @override
  State<TabButton> createState() => _TabButtonState();
}

class _TabButtonState extends State<TabButton> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final containerBg = isDark ? colors.bgTertiary : colors.bgSecondary;
    final inactiveTextColor = isDark ? colors.textOnColor : colors.textPrimary;

    return Container(
      height: 47,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _updateIndex(0),
              behavior: HitTestBehavior.opaque,
              child: Container(
                decoration: BoxDecoration(
                  color: _selectedIndex == 0
                      ? (isDark ? AppColors.lime100 : colors.primaryInitial)
                      : Colors.transparent,
                  borderRadius: BorderRadius.zero,
                ),
                child: Center(
                  child: Text(
                    widget.firstTabLabel,
                    style: AppTextStyles.headline2.copyWith(
                      color: _selectedIndex == 0
                          ? colors.textContrast
                          : inactiveTextColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => _updateIndex(1),
              behavior: HitTestBehavior.opaque,
              child: Container(
                decoration: BoxDecoration(
                  color: _selectedIndex == 1
                      ? (isDark ? AppColors.lime100 : colors.primaryInitial)
                      : Colors.transparent,
                  borderRadius: BorderRadius.zero,
                ),
                child: Center(
                  child: Text(
                    widget.secondTabLabel,
                    style: AppTextStyles.headline2.copyWith(
                      color: _selectedIndex == 1
                          ? colors.textContrast
                          : inactiveTextColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _updateIndex(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
      widget.onTabChanged(index);
    }
  }
}
