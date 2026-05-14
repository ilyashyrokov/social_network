import 'package:flutter/material.dart';

import 'app_theme_colors.dart';

class AppTheme {
  // Светлая тема
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    fontFamily: 'outfit',
    extensions: [AppThemeColors.light],
    scaffoldBackgroundColor: AppThemeColors.light.bgPrimary,
    appBarTheme: AppBarTheme(
      backgroundColor: AppThemeColors.light.bgPrimary,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    colorScheme: ColorScheme.light(
      primary: AppThemeColors.light.primaryInitial,
      onPrimary: AppThemeColors.light.textContrast,
      surface: AppThemeColors.light.bgPrimary,
      onSurface: AppThemeColors.light.textPrimary,
      error: AppThemeColors.light.textNegative,
    ),
  );

  // Темная тема
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'outfit',
    extensions: [AppThemeColors.dark],
    scaffoldBackgroundColor: AppThemeColors.dark.bgPrimary,
    appBarTheme: AppBarTheme(
      backgroundColor: AppThemeColors.dark.bgPrimary,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    colorScheme: ColorScheme.dark(
      primary: AppThemeColors.dark.primaryInitial,
      onPrimary: AppThemeColors.dark.textContrast,
      surface: AppThemeColors.dark.bgPrimary,
      onSurface: AppThemeColors.dark.textPrimary,
      error: AppThemeColors.dark.textNegative,
    ),
  );
}
