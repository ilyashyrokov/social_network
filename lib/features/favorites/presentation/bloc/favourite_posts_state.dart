part of 'favourite_posts_bloc.dart';

sealed class FavouritePostsState {}

final class FavouritePostsInitial extends FavouritePostsState {}

final class FavouritePostsLoadInProgress extends FavouritePostsState {}

final class FavouritePostsLoadSuccess extends FavouritePostsState {
  final List<Fragment$PostFields> posts;

  FavouritePostsLoadSuccess(this.posts);
}

final class FavouritePostsLoadFailure extends FavouritePostsState {
  final String message;

  FavouritePostsLoadFailure(this.message);
}
