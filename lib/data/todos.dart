import 'package:todo_app/features/todo/models/todo.dart';
import 'package:todo_app/features/todo/models/todo_task.dart';

List<Todo> todos = [
  Todo(
    id: 1,
    title: 'Grocery Shopping',
    description: 'Buy groceries for the week',
    tasks: [
      TodoTask(id: uuid.v4(), text: 'Buy milk', isCompleted: true),
      TodoTask(id: uuid.v4(), text: 'Buy bread', isCompleted: true),
      TodoTask(id: uuid.v4(), text: 'Buy eggs', isCompleted: true),
      TodoTask(id: uuid.v4(), text: 'Buy fruits'),
    ],
  ),
  Todo(
    id: 2,
    title: 'Workout',
    description: 'Go to the gym for a workout session',
    tasks: [
      TodoTask(id: uuid.v4(), text: 'Warm-up exercises', isCompleted: true),
      TodoTask(id: uuid.v4(), text: 'Cardio workout'),
      TodoTask(id: uuid.v4(), text: 'Strength training'),
      TodoTask(id: uuid.v4(), text: 'Cool down stretches', isCompleted: true),
    ],
  ),
  Todo(
    id: 3,
    title: 'Read a Book',
    description: 'Finish reading the current book',
    tasks: [
      TodoTask(id: uuid.v4(), text: 'Read chapter 1', isCompleted: true),
      TodoTask(id: uuid.v4(), text: 'Read chapter 2'),
      TodoTask(id: uuid.v4(), text: 'Read chapter 3'),
      TodoTask(id: uuid.v4(), text: 'Read chapter 4'),
    ],
  ),
];
