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
    builder: (BuildContext dialogContext) => CupertinoTheme(
      data: CupertinoThemeData(barBackgroundColor: colors.bgPrimary),
      child: CupertinoActionSheet(
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(dialogContext);
              pickImage(ImageSource.camera);
            },
            child: Text(
              'Take a photo',
              style: AppTextStyles.body2.copyWith(color: colors.textAccent),
            ),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(dialogContext);
              pickImage(ImageSource.gallery);
            },
            child: Text(
              'Choose from the library',
              style: AppTextStyles.body2.copyWith(color: colors.textAccent),
            ),
          ),
          if (showDelete && onDelete != null)
            CupertinoActionSheetAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(dialogContext);
                onDelete.call();
              },
              child: Text(
                'Delete photo',
                style: AppTextStyles.body2.copyWith(color: colors.textNegative),
              ),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(dialogContext);
          },
          child: Text(
            'Cancel',
            style: AppTextStyles.body2.copyWith(color: colors.textAccent),
          ),
        ),
      ),
    ),
  );
}
