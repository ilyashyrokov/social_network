import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/data/posts.graphql.dart';
import '../../../../core/data/repositories/posts_repository.dart';
import '../../../../graphql/schema.graphql.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final PostsRepository _postsRepository;

  PostsBloc(this._postsRepository) : super(PostsState()) {
    on<PostsFetchRequested>(_onPostsFetchRequested, transformer: droppable());
    on<PostLikeToggled>(_onPostLikeToggled);
  }

  Future<void> _onPostsFetchRequested(
    PostsFetchRequested event,
    Emitter<PostsState> emit,
  ) async {
    if (state.status == PostsStatus.loading) return;

    final isRefresh = event.isRefresh || state.filterType != event.filterType;

    if (!isRefresh && state.hasReachedMax) return;

    emit(
      state.copyWith(
        status: PostsStatus.loading,
        filterType: event.filterType,
        posts: isRefresh ? [] : state.posts,
        hasReachedMax: isRefresh ? false : state.hasReachedMax,
        nextCursor: isRefresh ? null : state.nextCursor,
      ),
    );

    try {
      final result = await _postsRepository.getFeed(
        Input$FindPostsRequest(
          type: event.filterType,
          limit: 10,
          afterCursor: isRefresh ? null : state.nextCursor,
        ),
      );

      if (state.filterType != event.filterType) return;

      emit(
        state.copyWith(
          status: PostsStatus.success,
          posts: isRefresh ? result.data : [...state.posts, ...result.data],
          hasReachedMax: result.afterCursor == null,
          nextCursor: result.afterCursor,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: PostsStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void _onPostLikeToggled(PostLikeToggled event, Emitter<PostsState> emit) {
    final bool newIsLiked = !event.wasLiked;

    final updatedPosts = state.posts.map((post) {
      if (post.id == event.postId) {
        if (post.isLiked == newIsLiked) return post;

        final double currentLikes = post.likesCount;
        final double newLikesCount = newIsLiked
            ? currentLikes + 1
            : (currentLikes > 0 ? currentLikes - 1 : 0);

        return post.copyWith(isLiked: newIsLiked, likesCount: newLikesCount);
      }
      return post;
    }).toList();

    emit(state.copyWith(posts: updatedPosts));

    _postsRepository.toggleLike(event.postId, event.wasLiked, post: event.post);
  }
}
