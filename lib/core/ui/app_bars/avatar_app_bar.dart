import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AvatarAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String label;
  final Image? avatar;

  const AvatarAppBar({super.key, required this.label, this.avatar});

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: AppTextStyles.title2.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: avatar == null ? Colors.grey : null,
                image: avatar != null
                    ? DecorationImage(image: avatar!.image, fit: BoxFit.cover)
                    : null,
              ),
              child: avatar == null ? null : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
