import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

void main() {
  group('Result Monad', () {
    test('Success holds correct data', () {
      final Result<String, Exception> res = Result.success('data');

      expect(res.isSuccess, isTrue);
      expect(res.isFailure, isFalse);

      final val = res.match(onSuccess: (d) => d, onFailure: (e) => 'error');
      expect(val, equals('data'));
    });

    test('Failure holds correct error', () {
      final Result<String, AppException> res = Result.failure(
        const NetworkException(message: 'timeout'),
      );

      expect(res.isSuccess, isFalse);
      expect(res.isFailure, isTrue);

      final errObj = res.match(onSuccess: (d) => null, onFailure: (e) => e);

      expect(errObj, isA<NetworkException>());
    });
  });
}
