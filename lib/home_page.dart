import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_repository.dart';
import 'task.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const route = '/home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TaskRepository _repo;
  List<Task> _tasks = [];
  bool _loading = true;
  bool _repoInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_repoInitialized) {
      _repo = Provider.of<TaskRepository>(context);
      _repoInitialized = true;
      _load();
    }
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      _tasks = await _repo.fetchTasks();
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _addTaskDialog() async {
    final controller = TextEditingController();
    final title = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Task'),
        content: TextField(
          key: const Key('addTaskField'),
          controller: controller,
          decoration: const InputDecoration(hintText: 'Task title'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            key: const Key('saveTaskButton'),
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (title != null && title.trim().isNotEmpty) {
      final t = await _repo.addTask(title.trim());
      setState(() => _tasks = [..._tasks, t]);
    }
  }

  Future<void> _toggle(Task t) async {
    await _repo.toggleDone(t.id, !t.done);
    setState(() {
      final idx = _tasks.indexWhere((x) => x.id == t.id);
      _tasks[idx] = t.copyWith(done: !t.done);
    });
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)?.settings.arguments as String? ?? 'User';
    return Scaffold(
      appBar: AppBar(title: Text('Welcome, $email')),
      floatingActionButton: FloatingActionButton(
        key: const Key('addTaskFab'),
        onPressed: _addTaskDialog,
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _tasks.isEmpty
              ? const Center(child: Text('No tasks yet'))
              : ListView.builder(
                  itemCount: _tasks.length,
                  itemBuilder: (_, i) {
                    final t = _tasks[i];
                    return CheckboxListTile(
                      key: Key('task_${t.id}'),
                      title: Text(t.title),
                      value: t.done,
                      onChanged: (_) => _toggle(t),
                    );
                  },
                ),
    );
  }
}

