import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';

void handleLike({
  required BuildContext context,
  required String id,
  required bool currentIsLiked,
  required int currentLikesCount,
  required Fragment$PostFields? post,
  required Function(bool newIsLiked, int newLikesCount) onUpdate,
}) {
  final wasLiked = currentIsLiked;
  final newIsLiked = !wasLiked;

  int newLikesCount = currentLikesCount + (newIsLiked ? 1 : -1);
  if (newLikesCount < 0) newLikesCount = 0;

  onUpdate(newIsLiked, newLikesCount);

  context
      .read<PostsRepository>()
      .toggleLike(id, wasLiked, post: post)
      .catchError((_) {
        onUpdate(wasLiked, currentLikesCount);
      });
}
