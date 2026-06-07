import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class ImageUploadSection extends StatelessWidget {
  final File? selectedImage;
  final VoidCallback onImageTap;

  const ImageUploadSection({
    super.key,
    required this.selectedImage,
    required this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasImage = selectedImage != null;

    return GestureDetector(
      onTap: onImageTap,
      child: hasImage
          ? Container(
              height: 166,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: isDark ? colors.bgTertiary : colors.bgSecondary,
                image: DecorationImage(
                  image: FileImage(selectedImage!),
                  fit: BoxFit.cover,
                ),
              ),
            )
          : DottedBorder(
              options: RoundedRectDottedBorderOptions(
                dashPattern: [10, 5],
                strokeWidth: 1.5,
                color: colors.borderDefault,
                radius: const Radius.circular(27),
              ),
              child: Container(
                height: 166,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: isDark ? colors.bgTertiary : colors.bgSecondary,
                ),
                child: _buildUploadPlaceholder(colors),
              ),
            ),
    );
  }

  Widget _buildUploadPlaceholder(AppThemeColors colors) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'assets/icons/cloud.svg',
          colorFilter: ColorFilter.mode(colors.iconPrimary, BlendMode.srcIn),
        ),
        const SizedBox(height: 8),
        Text(
          'Upload your photo here',
          style: AppTextStyles.body3.copyWith(color: colors.textPrimary),
        ),
      ],
    );
  }
}
