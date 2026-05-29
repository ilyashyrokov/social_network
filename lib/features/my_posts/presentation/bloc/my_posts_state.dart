part of 'my_posts_bloc.dart';

sealed class MyPostsState {}

final class MyPostsInitial extends MyPostsState {}

final class MyPostsLoadInProgress extends MyPostsState {}

final class MyPostsLoadSuccess extends MyPostsState {
  final List<Fragment$PostFields> posts;
  MyPostsLoadSuccess(this.posts);
}

final class MyPostsLoadFailure extends MyPostsState {
  final String message;
  MyPostsLoadFailure(this.message);
}
