import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/app_bars/exit_app_bar.dart';
import 'package:social_network/core/ui/avatar/app_avatar.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';
import 'package:social_network/core/utils/share_post.dart';

import '../../../../core/data/posts.graphql.dart';
import '../../../../core/utils/like_handler.dart';

@RoutePage()
class ExpandedPostScreen extends StatefulWidget {
  final String id;
  final String title;
  final String description;
  final String date;
  final String postPictureUrl;
  final String? avatarPictureUrl;
  final String authorDisplayName;
  final int likesCount;
  final bool isLiked;
  final Fragment$PostFields? post;
  final Function(bool isCurrentlyLiked)? onLikeTap;

  const ExpandedPostScreen({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.postPictureUrl,
    this.avatarPictureUrl,
    required this.authorDisplayName,
    required this.likesCount,
    required this.isLiked,
    this.post,
    this.onLikeTap,
  });

  @override
  State<ExpandedPostScreen> createState() => _ExpandedPostScreenState();
}

class _ExpandedPostScreenState extends State<ExpandedPostScreen> {
  late bool _isLiked;
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.isLiked;
    _likesCount = widget.likesCount;
  }

  void _onLikePressed() {
    if (widget.onLikeTap != null) {
      widget.onLikeTap!(_isLiked);
      setState(() {
        _isLiked = !_isLiked;
        _likesCount += _isLiked ? 1 : -1;
      });
      return;
    }

    handleLike(
      context: context,
      id: widget.id,
      currentIsLiked: _isLiked,
      currentLikesCount: _likesCount,
      post: widget.post,
      onUpdate: (newIsLiked, newLikesCount) {
        if (mounted) {
          setState(() {
            _isLiked = newIsLiked;
            _likesCount = newLikesCount;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: ExitAppBar(
        title: widget.title,
        onBackClick: () {
          context.router.pop({'isLiked': _isLiked, 'likesCount': _likesCount});
        },
        actionButton: Container(),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppDimensions.expandedPostScreenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.date,
                style: AppTextStyles.body6.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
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
              Text(
                widget.description,
                style: AppTextStyles.body6.copyWith(color: colors.textPrimary),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AppAvatar(avatarUrl: widget.avatarPictureUrl, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        widget.authorDisplayName,
                        style: AppTextStyles.body6.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      AppIconButton(
                        onPressed: _onLikePressed,
                        iconPath: 'assets/icons/Union.svg',
                        size: 20,
                        color: _isLiked
                            ? colors.iconAccent
                            : colors.iconSecondary,
                        pressedColor: colors.iconAccent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _likesCount.toString(),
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
      ),
    );
  }
}
