import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/graphql/schema.graphql.dart';

part 'my_posts_event.dart';
part 'my_posts_state.dart';

class MyPostsBloc extends Bloc<MyPostsEvent, MyPostsState> {
  final PostsRepository _postsRepository;
  StreamSubscription? _likeSubscription;

  MyPostsBloc(this._postsRepository) : super(MyPostsInitial()) {
    on<MyPostsLoadRequested>(_onLoadRequested);
    on<MyPostToggled>(_onPostToggled);
    on<MyPostDeleteRequested>(_onDeleteRequested);

    _likeSubscription = _postsRepository.onLikeChanged.listen((event) {
      add(MyPostToggled(postId: event.postId, isLiked: event.isLiked));
    });
  }

  Future<void> _onLoadRequested(
    MyPostsLoadRequested event,
    Emitter<MyPostsState> emit,
  ) async {
    if (!event.isRefresh) {
      emit(MyPostsLoadInProgress());
    }
    try {
      final posts = await _postsRepository.getMyPosts(
        Input$FindMyPostsRequest(limit: 20),
      );
      emit(MyPostsLoadSuccess(posts));
    } catch (e) {
      emit(MyPostsLoadFailure(e.toString()));
    }
  }

  void _onPostToggled(MyPostToggled event, Emitter<MyPostsState> emit) {
    final currentState = state;
    if (currentState is MyPostsLoadSuccess) {
      final updatedPosts = currentState.posts.map((post) {
        if (post.id == event.postId) {
          final double currentLikes = post.likesCount;
          final double newLikesCount = event.isLiked
              ? currentLikes + 1
              : currentLikes - 1;

          return Fragment$PostFields(
            id: post.id,
            title: post.title,
            description: post.description,
            mediaUrl: post.mediaUrl,
            likesCount: newLikesCount < 0 ? 0 : newLikesCount,
            isLiked: event.isLiked,
            createdAt: post.createdAt,
            author: post.author,
            $__typename: post.$__typename,
          );
        }
        return post;
      }).toList();
      emit(MyPostsLoadSuccess(updatedPosts));
    }
  }

  Future<void> _onDeleteRequested(
    MyPostDeleteRequested event,
    Emitter<MyPostsState> emit,
  ) async {
    final currentState = state;
    if (currentState is MyPostsLoadSuccess) {
      try {
        // Optimistically remove from UI
        final updatedPosts = currentState.posts
            .where((post) => post.id != event.postId)
            .toList();
        emit(MyPostsLoadSuccess(updatedPosts));

        await _postsRepository.deletePost(event.postId);
      } catch (e) {
        // If failed, we might want to reload or show an error, 
        // but for simplicity we'll just keep the current state 
        // (the optimistic update is already emitted, maybe better to revert if failed)
        add(MyPostsLoadRequested(isRefresh: true));
      }
    }
  }

  @override
  Future<void> close() {
    _likeSubscription?.cancel();
    return super.close();
  }
}
