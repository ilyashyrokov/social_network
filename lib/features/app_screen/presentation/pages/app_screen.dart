import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:social_network/core/ui/app_bars/avatar_app_bar.dart';
import 'package:social_network/core/ui/app_bars/navigation_app_bar.dart';
import 'package:social_network/core/ui/drawer/app_drawer.dart';
import 'package:social_network/features/favorites/presentation/pages/favorites_screen.dart';
import 'package:social_network/features/main/presentation/pages/main_screen.dart';
import 'package:social_network/features/my_posts/presentation/pages/my_posts_screen.dart';

@RoutePage()
class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  int _currentIndex = 0;
  final String? _username = null; // Позже здесь будет загрузка имени

  final List<Widget> _screens = [
    const MainScreen(),
    const FavoritesScreen(),
    const MyPostsScreen(),
  ];

  final List<String> _titles = ['Main', 'Favorites', 'My posts'];

  @override
  Widget build(BuildContext context) {
    final String appBarLabel = _currentIndex == 0
        ? (_username != null && _username.isNotEmpty
              ? "Hello '$_username'!"
              : "Hello!")
        : _titles[_currentIndex];

    return Scaffold(
      drawer: const AppDrawer(name: 'Имя', surname: 'Фамилия'),
      drawerEnableOpenDragGesture: false,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(76),
        child: SafeArea(bottom: false, child: AvatarAppBar(label: appBarLabel)),
      ),
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: NavigationAppBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
