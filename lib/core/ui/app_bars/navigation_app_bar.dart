import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class NavigationAppBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NavigationAppBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: EdgeInsets.fromLTRB(
        0,
        15.5,
        0,
        MediaQuery.of(context).padding.bottom,
      ),
      color: colors.bgPrimary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildItem(
            context,
            index: 0,
            label: 'Main',
            iconPath: 'assets/icons/home.svg',
          ),
          const SizedBox(width: 44),
          _buildItem(
            context,
            index: 1,
            label: 'Favorites',
            iconPath: 'assets/icons/bookmark.svg',
          ),
          const SizedBox(width: 44),
          _buildItem(
            context,
            index: 2,
            label: 'My posts',
            iconPath: 'assets/icons/photo.svg',
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
    BuildContext context, {
    required int index,
    required String label,
    required String iconPath,
  }) {
    final colors = context.colors;
    final isActive = currentIndex == index;
    final color = isActive ? colors.iconAccent : colors.iconTertiary;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 80,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.caption1.copyWith(color: color),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.visible,
              softWrap: false,
            ),
          ],
        ),
      ),
    );
  }
}
