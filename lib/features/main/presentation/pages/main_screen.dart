import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/posts.graphql.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/ui/post/post_widget.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  final String? userName;

  const MainScreen({super.key, this.userName});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PostWidget(
              id: '1342423423423409284092847648972034823890348092384023840923',
              title: 'App',
              description: 'Описание тестового поста',
              date: '27.02.2005',
              postPictureUrl: 'https://via.placeholder.com/400',
              authorName: 'Admin',
              likesCount: 22,
              isLiked: true,
              onLikeTap: (wasLiked) {
                const postId = '1342423423423409284092847648972034823890348092384023840923';
                context.read<PostsRepository>().toggleLike(
                  postId,
                  wasLiked,
                  post: Fragment$PostFields(
                    id: postId,
                    title: 'App',
                    description: 'Описание тестового поста',
                    mediaUrl: 'https://via.placeholder.com/400',
                    likesCount: 22,
                    isLiked: !wasLiked,
                    createdAt: '27.02.2005',
                    author: Fragment$PostFields$author(
                      id: 'admin_id',
                      firstName: 'Admin',
                      $__typename: 'UserModel',
                    ),
                    $__typename: 'PostModel',
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
