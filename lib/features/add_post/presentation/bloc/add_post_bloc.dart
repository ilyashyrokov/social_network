import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/data/repositories/s3_repository.dart';
import 'package:social_network/graphql/schema.graphql.dart';

part 'add_post_event.dart';
part 'add_post_state.dart';

class AddPostBloc extends Bloc<AddPostEvent, AddPostState> {
  final PostsRepository _postsRepository;
  final S3Repository _s3Repository;

  AddPostBloc(this._postsRepository, this._s3Repository) : super(AddPostInitial()) {
    on<AddPostSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
    AddPostSubmitted event,
    Emitter<AddPostState> emit,
  ) async {
    if (event.image == null) {
      emit(AddPostFailure('Please select an image'));
      return;
    }

    emit(AddPostInProgress());
    try {
      // 1. Загружаем изображение на S3 и получаем чистую ссылку без query параметров
      final mediaUrl = await _s3Repository.uploadImage(event.image!, 'POSTS');

      // 2. Отправляем чистую ссылку в GraphQL запрос для создания поста
      await _postsRepository.createPost(
        Input$CreatePostRequest(
          title: event.title,
          description: event.description,
          mediaUrl: mediaUrl,
        ),
      );
      emit(AddPostSuccess());
    } catch (e) {
      emit(AddPostFailure(e.toString()));
    }
  }
}
