import 'package:app_core/app_core.dart';

import 'app_flavor.dart';
import 'environment.dart';

/// The root configuration injected at app startup.
/// Encapsulates environment flags, routing schemes, and backend keys.
class AppConfig extends Entity {
  const AppConfig({
    required this.environment,
    required this.flavor,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  /// The active environment (dev/staging/prod).
  final Environment environment;

  /// White-label flavor branding definitions.
  final AppFlavor flavor;

  /// Supabase project URL.
  final String supabaseUrl;

  /// Supabase public anonymous key.
  final String supabaseAnonKey;

  /// Helper to check if production.
  bool get isProduction => environment == Environment.prod;

  /// Helper to check if development.
  bool get isDevelopment => environment == Environment.dev;
}
