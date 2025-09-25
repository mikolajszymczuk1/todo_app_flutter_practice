import 'package:uuid/uuid.dart';

const Uuid uuid = Uuid();

class TodoTask {
  final String id;
  final String text;
  bool isCompleted;

  TodoTask({required this.id, required this.text, this.isCompleted = false});
}
