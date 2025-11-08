import 'package:flutter_test/flutter_test.dart';

abstract class Robot {
  Robot(this.tester);
  final WidgetTester tester;

  Future<void> settle() async {
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
  }
}
