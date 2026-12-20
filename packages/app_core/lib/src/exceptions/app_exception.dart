/// Base class for all handled exceptions within the platform.
/// Ensures standard formatting and safe logging practices.
abstract class AppException implements Exception {
  const AppException({
    required this.message,
    this.code,
    this.details,
    this.stackTrace,
  });

  /// User-friendly message (if applicable) or developer-friendly context.
  final String message;

  /// String code for analytics or explicit tracking (e.g. 'auth_timeout').
  final String? code;

  /// Additional payload or JSON properties from a network error.
  final dynamic details;

  /// Original stack trace if re-thrown.
  final StackTrace? stackTrace;

  @override
  String toString() {
    return 'AppException($code): $message${details != null ? ' | Details: $details' : ''}';
  }
}

/// Standard predefined exceptions.

class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.details,
    super.stackTrace,
  });
}

class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    super.code,
    super.details,
    super.stackTrace,
  });
}

class UnknownException extends AppException {
  const UnknownException({
    required super.message,
    super.code,
    super.details,
    super.stackTrace,
  });
}
