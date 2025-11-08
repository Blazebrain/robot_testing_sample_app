// A simple in-memory fake for fast tests & local demos
import 'package:sample_app/task.dart';
import 'package:sample_app/task_repository.dart';

class FakeTaskRepository implements TaskRepository {
  final _items = <Task>[];

  @override
  Future<Task> addTask(String title) async {
    final t = Task(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title);
    _items.add(t);
    return t;
  }

  @override
  Future<List<Task>> fetchTasks() async {
    return List.unmodifiable(_items);
  }

  @override
  Future<void> toggleDone(String id, bool done) async {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx != -1) _items[idx] = _items[idx].copyWith(done: done);
  }
}
