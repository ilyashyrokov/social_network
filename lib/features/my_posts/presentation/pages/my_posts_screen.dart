import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/router/auto_router_config.gr.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/round_icon_buttons/round_icon_button.dart';
import 'package:social_network/core/ui/empty_screen_widget/empty_screen_widget.dart';
import 'package:social_network/core/ui/post/post_widget.dart';
import 'package:social_network/core/utils/date_utils.dart';
import 'package:social_network/features/my_posts/presentation/bloc/my_posts_bloc.dart';
import 'package:social_network/features/my_posts/presentation/utils/swipe_to_delete.dart';

@RoutePage()
class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MyPostsBloc(context.read<PostsRepository>())
            ..add(MyPostsLoadRequested()),
      child: Scaffold(
        backgroundColor: context.colors.bgPrimary,
        body: BlocBuilder<MyPostsBloc, MyPostsState>(
          builder: (context, state) {
            if (state is MyPostsLoadInProgress) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MyPostsLoadSuccess) {
              if (state.posts.isEmpty) {
                return const Center(
                  child: EmptyScreenWidget(
                    label: "You haven't posted any posts yet",
                  ),
                );
              }
              return ListView.separated(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return SwipeToDelete(
                    key: ValueKey(post.id),
                    onDelete: () {
                      context.read<MyPostsBloc>().add(
                        MyPostDeleteRequested(post.id),
                      );
                    },
                    child: PostWidget(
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
                        context.read<PostsRepository>().toggleLike(
                          post.id,
                          wasLiked,
                          post: post,
                        );
                      },
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 4),
              );
            }

            if (state is MyPostsLoadFailure) {
              return Center(child: Text(state.message));
            }

            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: Padding(
          padding: EdgeInsetsGeometry.only(bottom: 16, right: 3),
          child: Builder(
            builder: (context) => RoundIconButton(
              size: 56,
              iconSize: 24,
              onPressed: () async {
                final success = await context.router.push(const AddPostRoute());
                if (success == true && context.mounted) {
                  context.read<MyPostsBloc>().add(
                    MyPostsLoadRequested(isRefresh: true),
                  );
                }
              },
              iconPath: 'assets/icons/add.svg',
            ),
          ),
        ),
      ),
    );
  }
}
