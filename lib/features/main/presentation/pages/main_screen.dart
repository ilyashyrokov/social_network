import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/post/post_widget.dart';
import 'package:social_network/core/utils/date_utils.dart';
import 'package:social_network/features/main/presentation/bloc/posts_bloc.dart';
import 'package:social_network/features/main/presentation/widgets/tab_button.dart';
import 'package:social_network/graphql/schema.graphql.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  final String? userName;

  const MainScreen({super.key, this.userName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PostsBloc(context.read<PostsRepository>())
            ..add(PostsFetchRequested(filterType: Enum$PostFilterType.NEW)),
      child: const MainView(),
    );
  }
}

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<PostsBloc>().state;
      context.read<PostsBloc>().add(
        PostsFetchRequested(filterType: state.filterType),
      );
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Center(
              child: TabButton(
                firstTabLabel: 'New',
                secondTabLabel: 'Top',
                onTabChanged: (index) {
                  final filterType = index == 0
                      ? Enum$PostFilterType.NEW
                      : Enum$PostFilterType.TOP;
                  context.read<PostsBloc>().add(
                    PostsFetchRequested(
                      filterType: filterType,
                      isRefresh: true,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<PostsBloc, PostsState>(
                builder: (context, state) {
                  if (state.status == PostsStatus.initial ||
                      (state.status == PostsStatus.loading &&
                          state.posts.isEmpty)) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.status == PostsStatus.failure &&
                      state.posts.isEmpty) {
                    return Center(child: Text(state.errorMessage ?? 'Error'));
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<PostsBloc>().add(
                        PostsFetchRequested(
                          filterType: state.filterType,
                          isRefresh: true,
                        ),
                      );
                    },
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: state.hasReachedMax
                          ? state.posts.length
                          : state.posts.length + 1,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        if (index >= state.posts.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        final post = state.posts[index];
                        return PostWidget(
                          id: post.id,
                          title: post.title,
                          description: post.description,
                          date: AppDateUtils.formatDate(post.createdAt),
                          postPictureUrl: post.mediaUrl,
                          avatarPictureUrl: post.author.avatarUrl,
                          authorName: post.author.firstName ?? '',
                          authorSurname: post.author.lastName,
                          likesCount: post.likesCount.toInt(),
                          isLiked: post.isLiked,
                          onLikeTap: (wasLiked) {
                            context.read<PostsBloc>().add(
                              PostLikeToggled(
                                postId: post.id,
                                wasLiked: wasLiked,
                                post: post,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
