part of 'favourite_posts_bloc.dart';

sealed class FavouritePostsEvent {
  const FavouritePostsEvent();
}

class FavouritePostsLoadRequested extends FavouritePostsEvent {
  final bool isRefresh;

  const FavouritePostsLoadRequested({this.isRefresh = false});
}

class FavouritePostToggled extends FavouritePostsEvent {
  final String postId;
  final bool isLiked;
  final Fragment$PostFields? post;

  const FavouritePostToggled({
    required this.postId,
    required this.isLiked,
    this.post,
  });
}
