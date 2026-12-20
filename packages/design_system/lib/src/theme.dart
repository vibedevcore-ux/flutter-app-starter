import 'package:flutter/material.dart';

import 'colors.dart';
import 'spacing.dart';
import 'typography.dart';

/// Central theme builder creating native [ThemeData] using our custom design tokens.
class AppTheme {
  const AppTheme._();

  /// Builds the fully mapped light theme instance.
  static ThemeData get light {
    final colors = AppColors.light();
    return _buildTheme(colors, Brightness.light);
  }

  /// Builds the fully mapped dark theme instance.
  static ThemeData get dark {
    final colors = AppColors.dark();
    return _buildTheme(colors, Brightness.dark);
  }

  static ThemeData _buildTheme(AppColors appColors, Brightness brightness) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: appColors.primary,
      onPrimary: appColors.onPrimary,
      secondary: appColors.secondary,
      onSecondary: appColors.onSecondary,
      error: appColors.error,
      onError: appColors.onPrimary,
      surface: appColors.surface,
      onSurface: appColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: appColors.primary,
      scaffoldBackgroundColor: appColors.background,
      colorScheme: colorScheme,
      textTheme: AppTypography.createTextTheme(appColors),
      dividerColor: appColors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: appColors.surface,
        foregroundColor: appColors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: appColors.primary,
          foregroundColor: appColors.onPrimary,
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.m,
            horizontal: AppSpacing.l,
          ),
          textStyle: AppTypography.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.xs),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: appColors.surfaceContainer,
        contentPadding: const EdgeInsets.all(AppSpacing.m),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xs),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xs),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xs),
          borderSide: BorderSide(color: appColors.primary, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xs),
          borderSide: BorderSide(color: appColors.error, width: 1.5),
        ),
      ),
    );
  }
}
