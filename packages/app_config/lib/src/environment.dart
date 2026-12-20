/// Represents the deployment environment.
enum Environment {
  dev,
  staging,
  prod;

  /// Parses string into [Environment] safely.
  /// Defaults to [Environment.dev] if unknown.
  static Environment fromString(String env) {
    return switch (env.toLowerCase()) {
      'dev' || 'development' => Environment.dev,
      'staging' => Environment.staging,
      'prod' || 'production' => Environment.prod,
      _ => Environment.dev,
    };
  }
}
