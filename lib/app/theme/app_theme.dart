import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    );

    return _themeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      snackBarBackgroundColor: const Color(0xFF0F172A),
      snackBarTextColor: Colors.white,
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    );

    return _themeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF0F172A),
      snackBarBackgroundColor: const Color(0xFFF8FAFC),
      snackBarTextColor: const Color(0xFF0F172A),
    );
  }

  static ThemeData _themeData({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color snackBarBackgroundColor,
    required Color snackBarTextColor,
  }) {
    return ThemeData(
      colorScheme: colorScheme,
      fontFamily: 'Noto Sans',
      fontFamilyFallback: const <String>[
        'Noto Sans Myanmar',
        'Noto Sans Myanmar UI',
      ],
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
        labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.medium),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: snackBarBackgroundColor,
        contentTextStyle: TextStyle(
          color: snackBarTextColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.5,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.small,
          borderSide: BorderSide(color: colorScheme.primary),
        ),
      ),
    );
  }
}
