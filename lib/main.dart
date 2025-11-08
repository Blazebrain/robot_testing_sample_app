import 'package:flutter/material.dart';
import 'task_repository.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'login_page.dart';
import 'home_page.dart';


void main() {
  // Provide an HTTP-backed repository (could be swapped with a fake via DI)
  final repo = HttpTaskRepository(client: http.Client());
  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});
  final TaskRepository repository;

  @override
  Widget build(BuildContext context) {
    return Provider<TaskRepository>.value(
      value: repository,
      child: MaterialApp(
        title: 'Robot & CI Demo',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        initialRoute: LoginPage.route,
        routes: {
          LoginPage.route: (_) => const LoginPage(),
          HomePage.route: (_) => const HomePage(),
        },
      ),
    );
  }
}
