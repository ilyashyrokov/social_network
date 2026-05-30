part of 'add_post_bloc.dart';

sealed class AddPostState {}

final class AddPostInitial extends AddPostState {}

final class AddPostInProgress extends AddPostState {}

final class AddPostSuccess extends AddPostState {}

final class AddPostFailure extends AddPostState {
  final String message;
  AddPostFailure(this.message);
}
