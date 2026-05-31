part of 'posts_bloc.dart';

enum PostsStatus { initial, loading, success, failure }

class PostsState {
  final PostsStatus status;
  final List<Fragment$PostFields> posts;
  final String? errorMessage;
  final Enum$PostFilterType filterType;
  final bool hasReachedMax;

  PostsState({
    this.status = PostsStatus.initial,
    this.posts = const [],
    this.errorMessage,
    this.filterType = Enum$PostFilterType.NEW,
    this.hasReachedMax = false,
  });

  PostsState copyWith({
    PostsStatus? status,
    List<Fragment$PostFields>? posts,
    String? errorMessage,
    Enum$PostFilterType? filterType,
    bool? hasReachedMax,
  }) {
    return PostsState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      errorMessage: errorMessage ?? this.errorMessage,
      filterType: filterType ?? this.filterType,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}
