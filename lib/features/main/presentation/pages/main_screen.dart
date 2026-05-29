import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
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
      body: Column(
        children: [
          PostWidget(
            title: 'App',
            description: 'dddd',
            date: '27.02.2005',
            postPictureUrl: 'deded',
            // avatarPictureUrl: 'fefff',
            authorName: 'deded',
            likesCount: 22,
            isLiked: true,
          ),
        ],
      ),
    );
  }
}
