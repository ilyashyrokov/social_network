import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';

class PostWidget extends StatefulWidget {
  final String title;
  final String description;
  final String date;
  final String postPictureUrl;
  final String? avatarPictureUrl;
  final String authorName;
  final String? authorSurname;
  final int likesCount;
  final bool isLiked;

  const PostWidget({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.postPictureUrl,
    this.avatarPictureUrl,
    required this.authorName,
    required this.likesCount,
    required this.isLiked,
    this.authorSurname,
  });

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  late bool isLiked;
  late int likesCount;

  @override
  void initState() {
    super.initState();

    isLiked = widget.isLiked;
    likesCount = widget.likesCount;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;

      if (isLiked) {
        likesCount++;
      } else {
        likesCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final String authorDisplayName =
        (widget.authorSurname != null && widget.authorSurname!.isNotEmpty)
        ? '${widget.authorName} ${widget.authorSurname![0]}.'
        : widget.authorName;

    return Container(
      color: colors.bgSecondary,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: AppTextStyles.body2.copyWith(color: colors.textPrimary),
              ),
              Text(
                widget.date,
                style: AppTextStyles.body6.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(17),
            child: Image.network(
              widget.postPictureUrl,
              height: 226,
              width: double.infinity,
              fit: BoxFit.cover,

              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }

                return Container(
                  height: 226,
                  color: colors.bgPrimary,
                  child: const Center(child: CircularProgressIndicator()),
                );
              },

              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/images/onboardingImage.jpg',
                  height: 226,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey,

                      image:
                          widget.avatarPictureUrl != null &&
                              widget.avatarPictureUrl!.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(widget.avatarPictureUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                  ),

                  const SizedBox(width: 8),

                  Text(
                    authorDisplayName,
                    style: AppTextStyles.body6.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  AppIconButton(
                    onPressed: toggleLike,
                    iconPath: 'assets/icons/Union.svg',
                    size: 20,

                    color: isLiked ? colors.iconAccent : colors.iconSecondary,

                    pressedColor: colors.iconAccent,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    likesCount.toString(),
                    style: AppTextStyles.body6.copyWith(
                      color: colors.iconSecondary,
                    ),
                  ),

                  const SizedBox(width: 16),

                  AppIconButton(
                    onPressed: () {
                      debugPrint('Share tapped');
                    },
                    iconPath: 'assets/icons/share.svg',
                    size: 20,
                    color: colors.iconPrimary,
                    pressedColor: colors.iconAccent,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
