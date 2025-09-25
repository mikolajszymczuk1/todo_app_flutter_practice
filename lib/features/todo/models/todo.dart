import 'package:todo_app/features/todo/models/todo_task.dart';

class Todo {
  final int id;
  final String title;
  final String description;
  final List<TodoTask> tasks;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    this.tasks = const [],
  });

  int get completedTasksCount =>
      tasks.where((task) => task.isCompleted).toList().length;

  int get totalTasksCount => tasks.length;
}
