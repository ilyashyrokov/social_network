part of 'add_post_bloc.dart';

sealed class AddPostEvent {}

class AddPostSubmitted extends AddPostEvent {
  final String title;
  final String description;
  final File? image;

  AddPostSubmitted({
    required this.title,
    required this.description,
    this.image,
  });
}
