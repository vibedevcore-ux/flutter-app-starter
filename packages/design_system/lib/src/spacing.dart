import 'package:flutter/widgets.dart';

/// Standard unified spacing grid for the platform.
/// Ensures 4pt / 8pt rhythmic scaling across all UI elements.
class AppSpacing {
  const AppSpacing._();

  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double s = 12.0;
  static const double m = 16.0;
  static const double l = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;

  /// `EdgeInsets.all(16.0)`
  static const EdgeInsets edgeInsetsM = EdgeInsets.all(m);

  /// `EdgeInsets.symmetric(horizontal: 16.0)`
  static const EdgeInsets edgeInsetsH = EdgeInsets.symmetric(horizontal: m);

  /// Transparent vertical and horizontal gap of 16.0
  static const SizedBox gapM = SizedBox(height: m, width: m);

  /// Transparent vertical and horizontal gap of 8.0
  static const SizedBox gapXs = SizedBox(height: xs, width: xs);
}
