class Task {
  Task({
    required this.id,
    required this.title,
    this.done = false,
  });
  
  final String id;
  final String title;
  bool done;

  Task copyWith({String? id, String? title, bool? done}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }
}
