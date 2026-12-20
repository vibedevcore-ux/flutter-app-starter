import '../exceptions/app_exception.dart';
import '../result/result.dart';

/// Base interface for all business use cases.
/// Guarantees that all external interactions resolve into a typed [Result].
abstract class UseCase<T, Params> {
  const UseCase();

  /// Executes the core logic of the use case given the [params].
  /// Returns an asynchronous [Result] bounded by [AppException].
  Future<Result<T, AppException>> call(Params params);
}

/// Marker interface for use cases that require no parameters.
class NoParams {
  const NoParams();
}

/// Synchronous version of a use case.
abstract class SyncUseCase<T, Params> {
  const SyncUseCase();

  /// Executes the core synchronous logic.
  Result<T, AppException> call(Params params);
}
