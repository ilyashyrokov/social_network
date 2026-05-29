import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../graphql/schema.graphql.dart';
import '../posts.graphql.dart';

class PostsRepository {
  final GraphQLClient _client;

  PostsRepository(this._client);

  // 1. Лента (Все посты)
  Future<List<Fragment$PostFields>> getFeed(
    Input$FindPostsRequest input,
  ) async {
    final result = await _client.query(
      QueryOptions(
        document: documentNodeQueryGetPosts,
        variables: Variables$Query$GetPosts(input: input).toJson(),
        parserFn: (data) => Query$GetPosts.fromJson(data),
      ),
    );
    if (result.hasException) throw result.exception!;
    return result.parsedData?.posts.data ?? [];
  }

  // 2. Мои посты
  Future<List<Fragment$PostFields>> getMyPosts(
    Input$FindMyPostsRequest input,
  ) async {
    final result = await _client.query(
      QueryOptions(
        document: documentNodeQueryGetMyPosts,
        variables: Variables$Query$GetMyPosts(input: input).toJson(),
        fetchPolicy: FetchPolicy.networkOnly,
        parserFn: (data) => Query$GetMyPosts.fromJson(data),
      ),
    );
    if (result.hasException) throw result.exception!;
    return result.parsedData?.myPosts.data ?? [];
  }

  // 3. Лайкнутые (Избранные) посты
  Future<List<Fragment$PostFields>> getLikedPosts(
    Input$FindFavouritePostsRequest input,
  ) async {
    final result = await _client.query(
      QueryOptions(
        document: documentNodeQueryGetFavouritePosts,
        variables: Variables$Query$GetFavouritePosts(input: input).toJson(),
        parserFn: (data) => Query$GetFavouritePosts.fromJson(data),
      ),
    );
    if (result.hasException) throw result.exception!;
    return result.parsedData?.favouritePosts.data ?? [];
  }

  // 4. Создание поста
  Future<Fragment$PostFields> createPost(Input$CreatePostRequest input) async {
    final result = await _client.mutate(
      MutationOptions(
        document: documentNodeMutationCreatePost,
        variables: Variables$Mutation$CreatePost(input: input).toJson(),
        parserFn: (data) => Mutation$CreatePost.fromJson(data),
      ),
    );
    if (result.hasException) throw result.exception!;
    return result.parsedData!.postCreate;
  }

  // 5. Переключение лайка
  Future<void> toggleLike(String id, bool isCurrentlyLiked) async {
    final options = MutationOptions(
      document: isCurrentlyLiked
          ? documentNodeMutationUnlikePost
          : documentNodeMutationLikePost,
      variables: Variables$Mutation$LikePost(
        input: Input$PostIdRequest(id: id),
      ).toJson(),
    );

    final result = await _client.mutate(options);
    if (result.hasException) throw result.exception!;
  }
}
