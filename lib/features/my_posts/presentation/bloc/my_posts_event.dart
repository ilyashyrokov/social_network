part of 'my_posts_bloc.dart';

sealed class MyPostsEvent {}

class MyPostsLoadRequested extends MyPostsEvent {
  final bool isRefresh;
  MyPostsLoadRequested({this.isRefresh = false});
}

class MyPostToggled extends MyPostsEvent {
  final String postId;
  final bool isLiked;

  MyPostToggled({required this.postId, required this.isLiked});
}

class MyPostDeleteRequested extends MyPostsEvent {
  final String postId;
  MyPostDeleteRequested(this.postId);
}
