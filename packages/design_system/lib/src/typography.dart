import 'package:flutter/material.dart';

import 'colors.dart';

/// Semantic typography scale overriding default Material behaviors.
class AppTypography {
  const AppTypography._();

  static const String _fontFamily = 'Inter';

  static TextStyle get displayLarge => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static TextStyle get h1 => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static TextStyle get h2 => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get h3 => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get bodyLarge => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get bodyMedium => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get labelLarge => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static TextStyle get labelSmall => const TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  /// Maps our scale to Flutter's [TextTheme] to restyle native widgets automatically.
  static TextTheme createTextTheme(AppColors colors) {
    return TextTheme(
      displayLarge: displayLarge.copyWith(color: colors.textPrimary),
      headlineLarge: h1.copyWith(color: colors.textPrimary),
      headlineMedium: h2.copyWith(color: colors.textPrimary),
      titleLarge: h3.copyWith(color: colors.textPrimary),
      bodyLarge: bodyLarge.copyWith(color: colors.textPrimary),
      bodyMedium: bodyMedium.copyWith(color: colors.textPrimary),
      labelLarge: labelLarge.copyWith(color: colors.textPrimary),
      labelSmall: labelSmall.copyWith(color: colors.textSecondary),
    );
  }
}
