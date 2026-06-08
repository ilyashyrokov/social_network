import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

void showImageActionSheet(
  BuildContext context, {
  required void Function(File file) onImagePicked,
  VoidCallback? onDelete,
  bool showDelete = false,
}) {
  final colors = context.colors;
  final picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      onImagePicked(File(image.path));
    }
  }

  showCupertinoModalPopup<void>(
    context: context,
    barrierColor: colors.bgOverlay,
    builder: (BuildContext dialogContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: colors.bgPrimary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _ActionTile(
                    title: 'Take a photo',
                    textColor: colors.textAccent,
                    onTap: () {
                      Navigator.pop(dialogContext);
                      pickImage(ImageSource.camera);
                    },
                  ),
                  _Separator(color: colors.borderDefault),
                  _ActionTile(
                    title: 'Choose from the library',
                    textColor: colors.textAccent,
                    onTap: () {
                      Navigator.pop(dialogContext);
                      pickImage(ImageSource.gallery);
                    },
                  ),
                  if (showDelete && onDelete != null) ...[
                    _Separator(color: colors.borderDefault),
                    _ActionTile(
                      title: 'Delete photo',
                      textColor: colors.textNegative,
                      onTap: () {
                        Navigator.pop(dialogContext);
                        onDelete.call();
                      },
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: colors.bgPrimary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: _ActionTile(
                title: 'Cancel',
                textColor: colors.textAccent,
                isBold: true,
                onTap: () => Navigator.pop(dialogContext),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ActionTile extends StatelessWidget {
  final String title;
  final Color textColor;
  final VoidCallback onTap;
  final bool isBold;

  const _ActionTile({
    required this.title,
    required this.textColor,
    required this.onTap,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      minimumSize: Size(0, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Center(
          child: Text(
            title,
            style: AppTextStyles.body2.copyWith(
              color: textColor,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _Separator extends StatelessWidget {
  final Color color;

  const _Separator({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(height: 0.5, color: color);
  }
}
