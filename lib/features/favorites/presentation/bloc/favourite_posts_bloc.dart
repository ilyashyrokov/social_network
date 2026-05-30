import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/graphql/schema.graphql.dart';

part 'favourite_posts_event.dart';
part 'favourite_posts_state.dart';

class FavouritePostsBloc
    extends Bloc<FavouritePostsEvent, FavouritePostsState> {
  final PostsRepository _postsRepository;
  StreamSubscription? _likeSubscription;

  FavouritePostsBloc(this._postsRepository) : super(FavouritePostsInitial()) {
    on<FavouritePostsLoadRequested>(_onLoadRequested);
    on<FavouritePostToggled>(_onPostToggled);

    _likeSubscription = _postsRepository.onLikeChanged.listen((event) {
      add(
        FavouritePostToggled(
          postId: event.postId,
          isLiked: event.isLiked,
          post: event.post,
        ),
      );
    });
  }

  Future<void> _onLoadRequested(
    FavouritePostsLoadRequested event,
    Emitter<FavouritePostsState> emit,
  ) async {
    if (!event.isRefresh) {
      emit(FavouritePostsLoadInProgress());
    }
    try {
      final posts = await _postsRepository.getLikedPosts(
        Input$FindFavouritePostsRequest(),
      );
      emit(FavouritePostsLoadSuccess(posts));
    } catch (e) {
      emit(FavouritePostsLoadFailure(e.toString()));
    }
  }

  Future<void> _onPostToggled(
    FavouritePostToggled event,
    Emitter<FavouritePostsState> emit,
  ) async {
    final currentState = state;
    if (currentState is FavouritePostsLoadSuccess) {
      final List<Fragment$PostFields> updatedPosts = List.from(
        currentState.posts,
      );

      if (!event.isLiked) {
        // Удаляем пост, если лайк убран
        updatedPosts.removeWhere((post) => post.id == event.postId);
        emit(FavouritePostsLoadSuccess(updatedPosts));
      } else {
        final index = updatedPosts.indexWhere((p) => p.id == event.postId);

        if (index != -1) {
          updatedPosts[index] = _updatePostFields(updatedPosts[index], true);
        } else if (event.post != null) {
          // Если лайкнули на другом экране, добавляем в список избранного
          updatedPosts.insert(0, _updatePostFields(event.post!, true));
        }
        emit(FavouritePostsLoadSuccess(updatedPosts));
      }
    }
  }

  Fragment$PostFields _updatePostFields(
    Fragment$PostFields post,
    bool isLiked,
  ) {
    if (post.isLiked == isLiked) return post;

    final double currentLikes = post.likesCount;
    return Fragment$PostFields(
      id: post.id,
      title: post.title,
      description: post.description,
      mediaUrl: post.mediaUrl,
      likesCount: isLiked
          ? currentLikes + 1
          : (currentLikes > 0 ? currentLikes - 1 : 0),
      isLiked: isLiked,
      createdAt: post.createdAt,
      author: post.author,
      $__typename: post.$__typename,
    );
  }

  @override
  Future<void> close() {
    _likeSubscription?.cancel();
    return super.close();
  }
}
