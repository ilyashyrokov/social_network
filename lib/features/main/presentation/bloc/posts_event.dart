part of 'posts_bloc.dart';

abstract class PostsEvent {}

class PostsFetchRequested extends PostsEvent {
  final Enum$PostFilterType filterType;
  final bool isRefresh;

  PostsFetchRequested({required this.filterType, this.isRefresh = false});
}

class PostLikeToggled extends PostsEvent {
  final String postId;
  final bool wasLiked;
  final Fragment$PostFields? post;

  PostLikeToggled({required this.postId, required this.wasLiked, this.post});
}
