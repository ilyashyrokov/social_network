import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_network/core/theme/bloc/theme_event.dart';
import 'package:social_network/core/theme/bloc/theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'theme_mode';

  ThemeBloc(ThemeMode initialMode) : super(ThemeState(initialMode)) {
    on<ThemeChanged>((event, emit) async {
      await _saveTheme(event.themeMode);
      emit(ThemeState(event.themeMode));
    });

    on<ThemeToggled>((event, emit) async {
      final newMode =
          state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
      await _saveTheme(newMode);
      emit(ThemeState(newMode));
    });
  }

  Future<void> _saveTheme(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }

  static Future<ThemeMode> getSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(_themeKey);
    if (themeName == null) return ThemeMode.system;
    return ThemeMode.values.firstWhere(
      (e) => e.name == themeName,
      orElse: () => ThemeMode.system,
    );
  }
}
