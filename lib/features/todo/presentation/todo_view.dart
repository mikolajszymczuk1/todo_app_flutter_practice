import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/data/todos.dart';
import 'package:todo_app/features/todo/models/todo.dart';
import 'package:todo_app/features/todo/presentation/subViews/todo_details_view.dart';
import 'package:todo_app/features/todo/presentation/widgets/common/todo_floating_button.dart';
import 'package:todo_app/features/todo/presentation/widgets/modals/create_todo_or_task_modal.dart';
import 'package:todo_app/features/todo/presentation/widgets/modals/remove_todo_modal.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_item.dart';
import 'package:todo_app/shared/utils/base_utils.dart';
import 'package:todo_app/shared/widgets/base_button.dart';
import 'package:todo_app/shared/widgets/base_input.dart';

class TodoView extends StatefulWidget {
  const TodoView({super.key});

  @override
  State<TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends State<TodoView> {
  final List<Todo> _todos = todos;
  final TextEditingController _searchController = TextEditingController();
  List<Todo> _filteredTodos = [];

  void _filterTodos() {
    setState(() {
      final query = _searchController.text.toLowerCase();
      _filteredTodos = _todos
          .where((todo) => todo.title.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _filteredTodos = _todos;
    _searchController.addListener(_filterTodos);
  }

  Future<void> _handleCreateTodo() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.primaryWhite,
      builder: (ctx) => CreateTodoOrTaskModal(
        isForTodo: true,
        onCreate: (text, description) {
          setState(() {
            final newTodo = Todo(
              id: _todos.isNotEmpty ? _todos.last.id + 1 : 1,
              title: text,
              description: description!,
              tasks: [],
            );
            _todos.add(newTodo);
          });

          _filterTodos();

          BaseUtils.showSnackBarMessage(context, 'Todo created successfully');
        },
      ),
    );
  }

  Future<void> _handleDeleteTodo(int id) async {
    await showDialog(
      context: context,
      builder: (context) => RemoveTodoModal(
        onRemove: () {
          setState(() {
            _todos.removeWhere((todo) => todo.id == id);
          });

          _filterTodos();

          Navigator.of(context).pop();
          BaseUtils.showSnackBarMessage(context, 'Todo removed successfully');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Todo', style: context.typography.headingLarge),
      backgroundColor: context.colors.primaryWhite,
      shadowColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: context.spacing.lg),
          child: BaseButton(
            label: 'Add',
            icon: FaIcon(
              FontAwesomeIcons.plus,
              color: context.colors.primaryWhite,
              size: context.spacing.md,
            ),
            onClick: _handleCreateTodo,
          ),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(context.spacing.lg),
            child: BaseInput(controller: _searchController),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.xl),
              child: ListView.separated(
                itemCount: _filteredTodos.length,
                separatorBuilder: (context, index) => Divider(
                  color: context.colors.primaryDark.withValues(alpha: 0.1),
                  height: context.spacing.xl2,
                ),
                itemBuilder: (context, index) {
                  final Todo currentTodo = _filteredTodos[index];

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.sm,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TodoDetailsView(
                              todo: currentTodo,
                              onTaskChange: () => setState(() {}),
                            ),
                          ),
                        );
                      },
                      child: TodoItem(
                        id: currentTodo.id,
                        title: currentTodo.title,
                        description: currentTodo.description,
                        completedTasks: currentTodo.completedTasksCount,
                        totalTasks: currentTodo.totalTasksCount,
                        onDelete: _handleDeleteTodo,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    ),
    floatingActionButton: !BaseUtils.isIOS(context)
        ? Padding(
            padding: EdgeInsets.only(right: context.spacing.md),
            child: TodoFloatingButton(onClick: _handleCreateTodo),
          )
        : null,
    floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
  );
}
