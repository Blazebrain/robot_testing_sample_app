import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'robot.dart';

class HomeRobot extends Robot {
  HomeRobot(super.tester);

  Future<void> expectWelcome(String email) async {
    expect(find.textContaining('Welcome, $email'), findsOneWidget);
  }

  Future<void> expectNoTasks() async {
    expect(find.text('No tasks yet'), findsOneWidget);
  }

  Future<void> addTask(String title) async {
    await tester.tap(find.byKey(const Key('addTaskFab')));
    await settle();
    await tester.enterText(find.byKey(const Key('addTaskField')), title);
    await tester.tap(find.byKey(const Key('saveTaskButton')));
    await settle();
  }

  Future<void> expectTaskCount(int count) async {
    final tiles = find.byType(CheckboxListTile);
    expect(tiles, findsNWidgets(count));
  }

  Future<void> toggleTaskAt(int index) async {
    final tiles = find.byType(CheckboxListTile);
    final t = tiles.at(index);
    await tester.tap(t);
    await settle();
  }
}
