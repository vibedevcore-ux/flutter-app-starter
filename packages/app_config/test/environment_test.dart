import 'package:app_config/app_config.dart';
import 'package:test/test.dart';

void main() {
  group('Environment parsing', () {
    test('Parses precise environments', () {
      expect(Environment.fromString('dev'), equals(Environment.dev));
      expect(Environment.fromString('prod'), equals(Environment.prod));
      expect(Environment.fromString('staging'), equals(Environment.staging));
    });

    test('Parses aliases and cases', () {
      expect(Environment.fromString('Development'), equals(Environment.dev));
      expect(Environment.fromString('PRODUCTION'), equals(Environment.prod));
    });

    test('Defaults to dev for unknown inputs', () {
      expect(Environment.fromString('unknown_string'), equals(Environment.dev));
      expect(Environment.fromString(''), equals(Environment.dev));
    });
  });
}
