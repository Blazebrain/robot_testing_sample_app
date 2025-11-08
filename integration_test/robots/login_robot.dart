import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'robot.dart';

class LoginRobot extends Robot {
  LoginRobot(super.tester);

  Future<void> enterEmail(String value) async {
    await tester.enterText(find.byKey(const Key('emailField')), value);
  }

  Future<void> enterPassword(String value) async {
    await tester.enterText(find.byKey(const Key('passwordField')), value);
  }

  Future<void> tapSignIn() async {
    await tester.tap(find.byKey(const Key('signInButton')));
    await settle();
  }
}
