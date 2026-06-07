import 'dart:io';

import 'package:flutter/material.dart';
import 'package:social_network/core/ui/avatar/app_avatar.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/round_icon_buttons/round_icon_button.dart';
import 'package:social_network/core/utils/show_image_action_sheet.dart';

class ProfileHeader extends StatelessWidget {
  final File? selectedImage;
  final String? avatarUrl;
  final VoidCallback onImageSelected;
  final VoidCallback onImageDeleted;

  const ProfileHeader({
    super.key,
    this.selectedImage,
    this.avatarUrl,
    required this.onImageSelected,
    required this.onImageDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          selectedImage != null
              ? Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: FileImage(selectedImage!),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              : AppAvatar(size: 160, avatarUrl: avatarUrl),
          Positioned(
            bottom: 0,
            left: 122,
            child: RoundIconButton(
              iconPath: 'assets/icons/camera.svg',
              size: 38,
              iconSize: 22,
              onPressed: () => showImageActionSheet(
                context,
                onImagePicked: (file) => onImageSelected(),
                showDelete: true,
                onDelete: onImageDeleted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
