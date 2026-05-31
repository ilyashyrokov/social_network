import 'package:flutter/material.dart';
import 'package:social_network/core/theme/bloc/theme_bloc.dart';
import 'package:social_network/social_network.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final initialThemeMode = await ThemeBloc.getSavedTheme();
  runApp(SocialNetwork(initialThemeMode: initialThemeMode));
}
