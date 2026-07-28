import 'package:flutter/material.dart';

sealed class ThemeEvent {}

class ThemeChanged extends ThemeEvent {
  final ThemeMode themeMode;

  ThemeChanged(this.themeMode);
}

class ThemeToggled extends ThemeEvent {}
