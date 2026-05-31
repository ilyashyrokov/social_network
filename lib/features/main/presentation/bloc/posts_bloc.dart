import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/data/posts.graphql.dart';
import '../../../../core/data/repositories/posts_repository.dart';
import '../../../../graphql/schema.graphql.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final PostsRepository _postsRepository;
  StreamSubscription? _likeSubscription;

  PostsBloc(this._postsRepository) : super(PostsState()) {
    on<PostsFetchRequested>(_onPostsFetchRequested);
    on<PostLikeToggled>(_onPostLikeToggled);

    _likeSubscription = _postsRepository.onLikeChanged.listen((event) {
      add(PostLikeToggled(postId: event.postId, wasLiked: !event.isLiked));
    });
  }

  Future<void> _onPostsFetchRequested(
    PostsFetchRequested event,
    Emitter<PostsState> emit,
  ) async {
    if (event.isRefresh) {
      emit(
        state.copyWith(
          status: PostsStatus.loading,
          filterType: event.filterType,
          posts: [],
          hasReachedMax: false,
        ),
      );
    } else if (state.hasReachedMax && state.filterType == event.filterType) {
      return;
    }

    if (state.status == PostsStatus.initial ||
        event.isRefresh ||
        state.filterType != event.filterType) {
      emit(
        state.copyWith(
          status: PostsStatus.loading,
          filterType: event.filterType,
        ),
      );
    }

    try {
      final posts = await _postsRepository.getFeed(
        Input$FindPostsRequest(
          type: event.filterType,
          limit: 10,
          afterCursor: event.isRefresh || state.filterType != event.filterType
              ? null
              : (state.posts.isNotEmpty ? state.posts.last.id : null),
        ),
      );

      final currentPosts =
          event.isRefresh || state.filterType != event.filterType
          ? <Fragment$PostFields>[]
          : List<Fragment$PostFields>.from(state.posts);

      emit(
        state.copyWith(
          status: PostsStatus.success,
          posts: currentPosts..addAll(posts),
          hasReachedMax: posts.length < 10,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: PostsStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void _onPostLikeToggled(PostLikeToggled event, Emitter<PostsState> emit) {
    // Обновляем состояние списка локально
    final updatedPosts = state.posts.map((post) {
      if (post.id == event.postId) {
        final bool newIsLiked = !event.wasLiked;
        final double currentLikes = post.likesCount;
        final double newLikesCount = newIsLiked
            ? currentLikes + 1
            : (currentLikes > 0 ? currentLikes - 1 : 0);

        return post.copyWith(isLiked: newIsLiked, likesCount: newLikesCount);
      }
      return post;
    }).toList();

    emit(state.copyWith(posts: updatedPosts));

    if (event is! _InternalLikeUpdate) {
      _postsRepository.toggleLike(event.postId, event.wasLiked);
    }
  }

  @override
  Future<void> close() {
    _likeSubscription?.cancel();
    return super.close();
  }
}

class _InternalLikeUpdate extends PostLikeToggled {
  _InternalLikeUpdate({required super.postId, required super.wasLiked});
}
