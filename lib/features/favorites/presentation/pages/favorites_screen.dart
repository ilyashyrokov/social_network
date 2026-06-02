import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/empty_screen_widget/empty_screen_widget.dart';
import 'package:social_network/core/ui/post/post_widget.dart';
import 'package:social_network/core/utils/date_utils.dart';
import 'package:social_network/features/favorites/presentation/bloc/favourite_posts_bloc.dart';

@RoutePage()
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late final FavouritePostsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = FavouritePostsBloc(context.read<PostsRepository>());
    _bloc.add(const FavouritePostsLoadRequested());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        backgroundColor: context.colors.bgPrimary,
        body: RefreshIndicator(
          onRefresh: () async {
            _bloc.add(const FavouritePostsLoadRequested(isRefresh: true));
            await _bloc.stream.firstWhere(
              (state) => state is! FavouritePostsLoadInProgress,
            );
          },
          child: BlocBuilder<FavouritePostsBloc, FavouritePostsState>(
            builder: (context, state) {
              if (state is FavouritePostsLoadInProgress) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is FavouritePostsLoadSuccess) {
                if (state.posts.isEmpty) {
                  return LayoutBuilder(
                    builder: (context, constraints) => ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const Center(
                          child: EmptyScreenWidget(
                            label:
                                "You haven't added anything\nto your favorites yet",
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: state.posts.length,
                  itemBuilder: (context, index) {
                    final post = state.posts[index];
                    return PostWidget(
                      key: ValueKey(post.id),
                      id: post.id,
                      title: post.title,
                      description: post.description,
                      date: AppDateUtils.formatDate(post.createdAt),
                      postPictureUrl: post.mediaUrl,
                      avatarPictureUrl: post.author.avatarUrl,
                      authorName: post.author.firstName ?? 'Undefined',
                      authorSurname: post.author.lastName,
                      likesCount: post.likesCount.toInt(),
                      isLiked: post.isLiked,
                      onLikeTap: (wasLiked) {
                        _bloc.add(
                          FavouritePostToggled(
                            postId: post.id,
                            isLiked: !wasLiked,
                            post: post,
                          ),
                        );
                        context.read<PostsRepository>().toggleLike(
                          post.id,
                          wasLiked,
                          post: post,
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 4),
                );
              }
              if (state is FavouritePostsLoadFailure) {
                return LayoutBuilder(
                  builder: (context, constraints) => ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      Container(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(child: Text(state.message)),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
