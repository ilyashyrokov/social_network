import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

final _picker = ImagePicker();
bool _isPickerShowing = false;

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}

void showImageActionSheet(
  BuildContext context, {
  required void Function(File file) onImagePicked,
  VoidCallback? onDelete,
  bool showDelete = false,
}) {
  if (_isPickerShowing) return;
  _isPickerShowing = true;

  final colors = context.colors;

  Future<void> cropImage(String sourcePath) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: sourcePath,
      uiSettings: [
        AndroidUiSettings(
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: 'Cropper',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(),
          ],
        ),
      ],
    );

    if (croppedFile != null) {
      onImagePicked(File(croppedFile.path));
    }
  }

  Future<void> pickImage(ImageSource source, BuildContext dialogContext) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (dialogContext.mounted) {
        Navigator.pop(dialogContext);
      }
      if (image != null) {
        await cropImage(image.path);
      }
    } catch (e) {
      if (dialogContext.mounted) {
        Navigator.pop(dialogContext);
      }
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
                    onTap: () => pickImage(ImageSource.camera, dialogContext),
                  ),
                  _Separator(color: colors.borderDefault),
                  _ActionTile(
                    title: 'Choose from the library',
                    textColor: colors.textAccent,
                    onTap: () => pickImage(ImageSource.gallery, dialogContext),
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
  ).then((_) => _isPickerShowing = false);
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
