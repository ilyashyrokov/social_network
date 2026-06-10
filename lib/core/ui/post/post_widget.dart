import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/avatar/app_avatar.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';

import '../../utils/like_handler.dart';
import '../../utils/share_post.dart';

class PostWidget extends StatefulWidget {
  final String id;
  final String title;
  final String description;
  final String date;
  final String postPictureUrl;
  final String? avatarPictureUrl;
  final String authorName;
  final String? authorSurname;
  final int likesCount;
  final bool isLiked;
  final Function(bool isCurrentlyLiked)? onLikeTap;
  final Fragment$PostFields? post;

  const PostWidget({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.postPictureUrl,
    this.avatarPictureUrl,
    required this.authorName,
    required this.likesCount,
    required this.isLiked,
    this.authorSurname,
    this.onLikeTap,
    this.post,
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

  @override
  void didUpdateWidget(covariant PostWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLiked != widget.isLiked ||
        oldWidget.likesCount != widget.likesCount) {
      setState(() {
        isLiked = widget.isLiked;
        likesCount = widget.likesCount;
      });
    }
  }

  void toggleLike() {
    if (widget.onLikeTap != null) {
      widget.onLikeTap!(isLiked);
      return;
    }

    handleLike(
      context: context,
      id: widget.id,
      currentIsLiked: isLiked,
      currentLikesCount: likesCount,
      post: widget.post,
      onUpdate: (newIsLiked, newLikesCount) {
        if (mounted) {
          setState(() {
            isLiked = newIsLiked;
            likesCount = newLikesCount;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String authorDisplayName =
        (widget.authorSurname != null && widget.authorSurname!.isNotEmpty)
        ? '${widget.authorName} ${widget.authorSurname![0]}.'
        : widget.authorName;

    return GestureDetector(
      onTap: () async {
        final result = await context.router.push(
          ExpandedPostRoute(
            id: widget.id,
            title: widget.title,
            description: widget.description,
            date: widget.date,
            postPictureUrl: widget.postPictureUrl,
            avatarPictureUrl: widget.avatarPictureUrl,
            authorDisplayName: authorDisplayName,
            likesCount: likesCount,
            isLiked: isLiked,
            post: widget.post,
            onLikeTap: widget.onLikeTap,
          ),
        );

        if (result is Map<String, dynamic>) {
          setState(() {
            isLiked = result['isLiked'];
            likesCount = result['likesCount'];
          });
        }
      },
      child: Container(
        color: colors.bgSecondary,
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title.length > 30
                        ? '${widget.title.substring(0, 30)}...'
                        : widget.title,
                    style: AppTextStyles.body2.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    widget.date,
                    style: AppTextStyles.body6.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: Image.network(
                widget.postPictureUrl,
                height: 226,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  'assets/images/error.png',
                  height: 226,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    AppAvatar(avatarUrl: widget.avatarPictureUrl, size: 24),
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
                    const SizedBox(width: 4),
                    Text(
                      likesCount.toString(),
                      style: AppTextStyles.body6.copyWith(
                        color: colors.iconSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    AppIconButton(
                      onPressed: () {
                        sharePost(widget.title);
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
      ),
    );
  }
}
