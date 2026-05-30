part of 'my_posts_bloc.dart';

sealed class MyPostsEvent {}

class MyPostsLoadRequested extends MyPostsEvent {
  final bool isRefresh;
  MyPostsLoadRequested({this.isRefresh = false});
}
