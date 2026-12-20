import 'package:flutter/material.dart';

/// Semantic color palette for the Flutter App Starter.
class AppColors {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.background,
    required this.surface,
    required this.surfaceContainer,
    required this.error,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
  });

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color background;
  final Color surface;
  final Color surfaceContainer;
  final Color error;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;

  /// Standard light color palette.
  factory AppColors.light() {
    return const AppColors(
      primary: Color(0xFF0066FF),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFFE5F0FF),
      onSecondary: Color(0xFF0044AA),
      background: Color(0xFFF8F9FA),
      surface: Color(0xFFFFFFFF),
      surfaceContainer: Color(0xFFF1F3F5),
      error: Color(0xFFDC3545),
      textPrimary: Color(0xFF212529),
      textSecondary: Color(0xFF6C757D),
      divider: Color(0xFFDEE2E6),
    );
  }

  /// Standard dark color palette.
  factory AppColors.dark() {
    return const AppColors(
      primary: Color(0xFF3385FF),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF1A3355),
      onSecondary: Color(0xFF99C2FF),
      background: Color(0xFF121212),
      surface: Color(0xFF1E1E1E),
      surfaceContainer: Color(0xFF2C2C2C),
      error: Color(0xFFFF5252),
      textPrimary: Color(0xFFE0E0E0),
      textSecondary: Color(0xFFA0A0A0),
      divider: Color(0xFF333333),
    );
  }
}
