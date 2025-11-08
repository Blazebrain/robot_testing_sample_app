import 'dart:convert';
import 'package:http/http.dart' as http;
import 'task.dart';

abstract class TaskRepository {
  Future<List<Task>> fetchTasks();
  Future<Task> addTask(String title);
  Future<void> toggleDone(String id, bool done);
}

// A tiny HTTP-backed repository (points to a fake endpoint for demo)
class HttpTaskRepository implements TaskRepository {
  HttpTaskRepository({required this.client});
  final http.Client client;

  static const _base = 'https://example.test/api';

  @override
  Future<List<Task>> fetchTasks() async {
    final res = await client.get(Uri.parse('$_base/tasks'));
    if (res.statusCode != 200) throw Exception('Failed to load tasks');
    final list = (jsonDecode(res.body) as List)
        .map((e) => Task(id: e['id'], title: e['title'], done: e['done'] ?? false))
        .toList();
    return list;
  }

  @override
  Future<Task> addTask(String title) async {
    final res = await client.post(Uri.parse('$_base/tasks'),
        headers: {'content-type': 'application/json'}, body: jsonEncode({'title': title}));
    if (res.statusCode != 201) throw Exception('Failed to add');
    final e = jsonDecode(res.body);
    return Task(id: e['id'], title: e['title'], done: e['done'] ?? false);
  }

  @override
  Future<void> toggleDone(String id, bool done) async {
    final res = await client.patch(Uri.parse('$_base/tasks/$id'),
        headers: {'content-type': 'application/json'}, body: jsonEncode({'done': done}));
    if (res.statusCode != 200) throw Exception('Failed to toggle');
  }
}
