import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/empty_screen_widget/empty_screen_widget.dart';
import 'package:social_network/core/ui/post/post_widget.dart';
import 'package:social_network/features/favorites/presentation/bloc/favourite_posts_bloc.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          FavouritePostsBloc(context.read<PostsRepository>())
            ..add(const FavouritePostsLoadRequested()),
      child: Scaffold(
        backgroundColor: context.colors.bgPrimary,
        body: BlocBuilder<FavouritePostsBloc, FavouritePostsState>(
          builder: (context, state) {
            if (state is FavouritePostsLoadInProgress) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is FavouritePostsLoadSuccess) {
              if (state.posts.isEmpty) {
                return const Center(
                  child: EmptyScreenWidget(
                    label: "You haven't added anything to your favorites yet",
                  ),
                );
              }
              return ListView.separated(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return PostWidget(
                    key: ValueKey(post.id),
                    id: post.id,
                    title: post.title,
                    description: post.description,
                    date: post.createdAt,
                    postPictureUrl: post.mediaUrl,
                    avatarPictureUrl: post.author.avatarUrl,
                    authorName: post.author.firstName ?? 'Undefined',
                    authorSurname: post.author.lastName,
                    likesCount: post.likesCount.toInt(),
                    isLiked: post.isLiked,
                    onLikeTap: (wasLiked) {
                      // Вызываем репозиторий. Он обновит Stream,
                      // на который подписан FavouritePostsBloc.
                      context.read<PostsRepository>().toggleLike(
                        post.id,
                        wasLiked,
                        post: post,
                      );
                    },
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 4),
              );
            }
            if (state is FavouritePostsLoadFailure) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
