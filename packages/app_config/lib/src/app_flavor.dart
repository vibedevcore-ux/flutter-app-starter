import 'package:app_core/app_core.dart';

/// Represents white-label branding dimensions.
/// Extends [Entity] to enforce immutability and domain purity.
class AppFlavor extends Entity {
  const AppFlavor({
    required this.name,
    required this.packageNameSuffix,
    required this.deepLinkScheme,
  });

  /// The human-readable application name (e.g., "StarterApp").
  final String name;

  /// Suffix used for bundle IDs (e.g., ".dev" or "").
  final String packageNameSuffix;

  /// Custom URI scheme for deep linking (e.g., "starterapp").
  final String deepLinkScheme;

  /// Helper factory for default branding.
  factory AppFlavor.defaultFlavor() {
    return const AppFlavor(
      name: 'StarterApp',
      packageNameSuffix: '',
      deepLinkScheme: 'starterapp',
    );
  }
}
