import 'package:flutter/material.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/features/todo/presentation/todo_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'TODO App',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(scaffoldBackgroundColor: context.colors.primaryWhite),
    home: const TodoView(),
  );
}
