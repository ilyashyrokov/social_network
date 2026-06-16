import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/graphql/schema.graphql.dart';

part 'my_posts_event.dart';
part 'my_posts_state.dart';

class MyPostsBloc extends Bloc<MyPostsEvent, MyPostsState> {
  final PostsRepository _postsRepository;

  MyPostsBloc(this._postsRepository) : super(MyPostsInitial()) {
    on<MyPostsLoadRequested>(_onLoadRequested);
    on<MyPostToggled>(_onPostToggled);
    on<MyPostDeleteRequested>(_onDeleteRequested);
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
          if (post.isLiked == event.isLiked) return post;

          final double currentLikes = post.likesCount;
          final double newLikesCount = event.isLiked
              ? currentLikes + 1
              : (currentLikes > 0 ? currentLikes - 1 : 0);

          return Fragment$PostFields(
            id: post.id,
            title: post.title,
            description: post.description,
            mediaUrl: post.mediaUrl,
            likesCount: newLikesCount,
            isLiked: event.isLiked,
            createdAt: post.createdAt,
            author: post.author,
            $__typename: post.$__typename,
          );
        }
        return post;
      }).toList();
      emit(MyPostsLoadSuccess(updatedPosts));

      _postsRepository.toggleLike(event.postId, !event.isLiked);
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
        add(MyPostsLoadRequested(isRefresh: true));
      }
    }
  }
}
