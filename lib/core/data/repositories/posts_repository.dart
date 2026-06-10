import 'dart:async';

import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../graphql/schema.graphql.dart';
import '../posts.graphql.dart';

class PostLikeChanged {
  final String postId;
  final bool isLiked;
  final Fragment$PostFields? post;

  PostLikeChanged({required this.postId, required this.isLiked, this.post});
}

class PostsPaginationResult {
  final List<Fragment$PostFields> data;
  final String? afterCursor;

  PostsPaginationResult({required this.data, this.afterCursor});
}

class PostsRepository {
  final GraphQLClient _client;

  final _likeChangeController = StreamController<PostLikeChanged>.broadcast();

  Stream<PostLikeChanged> get onLikeChanged => _likeChangeController.stream;

  PostsRepository(this._client);

  Future<PostsPaginationResult> getFeed(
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
    return PostsPaginationResult(
      data: result.parsedData?.posts.data ?? [],
      afterCursor: result.parsedData?.posts.pageInfo?.afterCursor,
    );
  }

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

  Future<List<Fragment$PostFields>> getLikedPosts(
    Input$FindFavouritePostsRequest input,
  ) async {
    final result = await _client.query(
      QueryOptions(
        document: documentNodeQueryGetFavouritePosts,
        variables: Variables$Query$GetFavouritePosts(input: input).toJson(),
        fetchPolicy: FetchPolicy.networkOnly,
        parserFn: (data) => Query$GetFavouritePosts.fromJson(data),
      ),
    );
    if (result.hasException) throw result.exception!;
    return result.parsedData?.favouritePosts.data ?? [];
  }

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

  Future<void> toggleLike(
    String id,
    bool wasLiked, {
    Fragment$PostFields? post,
  }) async {
    _likeChangeController.add(
      PostLikeChanged(postId: id, isLiked: !wasLiked, post: post),
    );

    final options = MutationOptions(
      document: wasLiked
          ? documentNodeMutationUnlikePost
          : documentNodeMutationLikePost,
      variables: Variables$Mutation$LikePost(
        input: Input$PostIdRequest(id: id),
      ).toJson(),
    );

    final result = await _client.mutate(options);
    if (result.hasException) {
      _likeChangeController.add(
        PostLikeChanged(postId: id, isLiked: wasLiked, post: post),
      );
      throw result.exception!;
    }
  }

  Future<void> deletePost(String id) async {
    final result = await _client.mutate(
      MutationOptions(
        document: documentNodeMutationDeletePost,
        variables: Variables$Mutation$DeletePost(
          input: Input$PostIdRequest(id: id),
        ).toJson(),
      ),
    );
    if (result.hasException) throw result.exception!;
  }
}
