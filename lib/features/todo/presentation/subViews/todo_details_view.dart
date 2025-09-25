import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/features/todo/models/todo.dart';
import 'package:todo_app/features/todo/models/todo_task.dart';
import 'package:todo_app/features/todo/presentation/widgets/common/completed_tasks_info.dart';
import 'package:todo_app/features/todo/presentation/widgets/common/todo_floating_button.dart';
import 'package:todo_app/features/todo/presentation/widgets/modals/create_todo_or_task_modal.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_task_item.dart';
import 'package:todo_app/shared/utils/base_utils.dart';
import 'package:todo_app/shared/widgets/base_button.dart';

class TodoDetailsView extends StatefulWidget {
  final Todo todo;
  final VoidCallback onTaskChange;

  const TodoDetailsView({
    super.key,
    required this.todo,
    required this.onTaskChange,
  });

  @override
  State<TodoDetailsView> createState() => _TodoDetailsViewState();
}

class _TodoDetailsViewState extends State<TodoDetailsView> {
  Future<void> _handleCreateTask() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.primaryWhite,
      builder: (ctx) => CreateTodoOrTaskModal(
        onCreate: (text, description) {
          setState(() {
            final newTaskId = uuid.v4();
            widget.todo.tasks.add(TodoTask(id: newTaskId, text: text));
          });
          widget.onTaskChange();
          BaseUtils.showSnackBarMessage(context, 'Task created successfully');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Todo Details', style: context.typography.headingLarge),
      backgroundColor: context.colors.primaryWhite,
      shadowColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: FaIcon(
          FontAwesomeIcons.arrowLeft,
          color: context.colors.primaryDark,
          size: context.spacing.md,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: context.spacing.sm),
          child: BaseButton(
            icon: FaIcon(
              FontAwesomeIcons.plus,
              color: context.colors.primaryWhite,
              size: context.spacing.md,
            ),
            onClick: _handleCreateTask,
          ),
        ),
      ],
    ),
    body: SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: context.spacing.lg,
          right: context.spacing.lg,
          top: context.spacing.md,
          bottom: context.spacing.xl,
        ),
        child: Column(
          children: [
            CompletedTasksInfo(
              title: widget.todo.title,
              completedTasks: widget.todo.completedTasksCount,
              totalTasks: widget.todo.totalTasksCount,
            ),

            Expanded(
              child: ReorderableListView.builder(
                padding: EdgeInsets.only(top: context.spacing.xl),
                buildDefaultDragHandles: false,
                proxyDecorator: (child, index, animation) => Material(
                  elevation: 15,
                  color: Colors.transparent,
                  shadowColor: Colors.transparent,
                  child: child,
                ),
                itemCount: widget.todo.tasks.length,
                onReorder: (int oldIndex, int newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) newIndex -= 1;
                    final item = widget.todo.tasks.removeAt(oldIndex);
                    widget.todo.tasks.insert(newIndex, item);
                  });
                },
                itemBuilder: (context, index) {
                  final task = widget.todo.tasks[index];

                  return ReorderableDragStartListener(
                    key: ValueKey(task.id),
                    index: index,
                    child: Column(
                      children: [
                        TodoTaskItem(
                          taskText: task.text,
                          isCompleted: task.isCompleted,
                          onChanged: (bool? value) {
                            setState(() {
                              task.isCompleted = value!;
                            });
                            widget.onTaskChange();
                          },
                          onDelete: () {
                            setState(() {
                              widget.todo.tasks.removeAt(index);
                            });
                            widget.onTaskChange();
                            BaseUtils.showSnackBarMessage(
                              context,
                              'Task removed successfully',
                            );
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.spacing.lg,
                          ),
                          child: Divider(
                            color: context.colors.primaryDark.withValues(
                              alpha: 0.1,
                            ),
                            height: 0,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
    floatingActionButton: !BaseUtils.isIOS(context)
        ? Padding(
            padding: EdgeInsets.only(right: context.spacing.md),
            child: TodoFloatingButton(onClick: _handleCreateTask),
          )
        : null,
    floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
  );
}
