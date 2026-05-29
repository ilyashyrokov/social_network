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
}
