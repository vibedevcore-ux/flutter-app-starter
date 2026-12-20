import 'package:flutter_test/flutter_test.dart';
import 'package:shared_ui/shared_ui.dart';
import 'package:flutter/material.dart';
import 'package:app_core/app_core.dart';

void main() {
  group('AppErrorView Tests', () {
    testWidgets('Displays AppException fields correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppErrorView(
              exception: UnknownException(message: 'Test Error', code: 'E1'),
            ),
          ),
        ),
      );

      expect(find.text('Test Error'), findsOneWidget);
      expect(find.text('ErrorCode: E1'), findsOneWidget);
    });
  });
}
