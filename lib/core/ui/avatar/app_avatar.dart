import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppAvatar extends StatelessWidget {
  final String? avatarUrl;
  final double size;

  const AppAvatar({super.key, this.avatarUrl, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.iconInitial,
        image: DecorationImage(
          image: avatarUrl != null && avatarUrl!.isNotEmpty
              ? NetworkImage(avatarUrl!)
              : AssetImage('assets/images/emptyProfile.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
