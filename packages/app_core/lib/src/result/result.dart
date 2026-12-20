/// A discriminated union representing either a successful outcome [Success]
/// or a failed outcome [Failure].
sealed class Result<T, E extends Exception> {
  const Result();

  /// Create a successful result.
  factory Result.success(T data) = Success<T, E>;

  /// Create a failed result.
  factory Result.failure(E error) = Failure<T, E>;

  /// Match the result executing the appropriate callback.
  R match<R>({
    required R Function(T data) onSuccess,
    required R Function(E error) onFailure,
  }) {
    return switch (this) {
      Success(data: final d) => onSuccess(d),
      Failure(error: final e) => onFailure(e),
    };
  }

  /// Check if the result is a success.
  bool get isSuccess => this is Success<T, E>;

  /// Check if the result is a failure.
  bool get isFailure => this is Failure<T, E>;
}

/// Represents a successful outcome.
class Success<T, E extends Exception> extends Result<T, E> {
  const Success(this.data);
  final T data;
}

/// Represents a failed outcome.
class Failure<T, E extends Exception> extends Result<T, E> {
  const Failure(this.error);
  final E error;
}
