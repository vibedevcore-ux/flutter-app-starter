import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppTheme Validation', () {
    test('Light theme maps primary color correctly', () {
      final theme = AppTheme.light;
      expect(theme.brightness, equals(Brightness.light));
      expect(theme.primaryColor, equals(const Color(0xFF0066FF)));
    });

    test('Dark theme maps primary color correctly', () {
      final theme = AppTheme.dark;
      expect(theme.brightness, equals(Brightness.dark));
      expect(theme.primaryColor, equals(const Color(0xFF3385FF)));
    });
  });

  group('Typography System Validation', () {
    test('Generate consistent custom sizes', () {
      final textTheme = AppTypography.createTextTheme(AppColors.light());
      expect(textTheme.displayLarge?.fontSize, equals(32.0));
      expect(textTheme.labelSmall?.fontSize, equals(12.0));
    });
  });
}
