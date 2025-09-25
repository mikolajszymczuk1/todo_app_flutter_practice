import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/shared/widgets/base_button.dart';
import 'package:todo_app/shared/widgets/base_input.dart';

class CreateTodoOrTaskModal extends StatefulWidget {
  final bool isForTodo;
  final Function(String text, String? description) onCreate;

  const CreateTodoOrTaskModal({
    super.key,
    required this.onCreate,
    this.isForTodo = false,
  });

  @override
  State<CreateTodoOrTaskModal> createState() => _CreateTodoOrTaskModalState();
}

class _CreateTodoOrTaskModalState extends State<CreateTodoOrTaskModal> {
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  void _handleCreate() {
    if (_textController.text.isEmpty && !widget.isForTodo) return;
    if ((_textController.text.isEmpty || _descriptionController.text.isEmpty) &&
        widget.isForTodo) {
      return;
    }

    widget.onCreate(
      _textController.text,
      widget.isForTodo ? _descriptionController.text : null,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Padding(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                widget.isForTodo ? 'Add new todo' : 'Add new task',
                style: context.typography.headingLarge,
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: FaIcon(
                  FontAwesomeIcons.xmark,
                  color: context.colors.primaryDark,
                  size: context.spacing.md,
                ),
              ),
            ],
          ),
          Gap(context.spacing.xl),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Task text', style: context.typography.headingNormal),
              Gap(context.spacing.sm),
              BaseInput(
                controller: _textController,
                noIcon: true,
                hintText: widget.isForTodo
                    ? 'Name of todo ...'
                    : 'Some task text ...',
              ),
              Gap(context.spacing.lg),
              if (widget.isForTodo) ...[
                Text(
                  'Short description',
                  style: context.typography.headingNormal,
                ),
                Gap(context.spacing.sm),
                BaseInput(
                  controller: _descriptionController,
                  noIcon: true,
                  hintText: 'Some description ...',
                ),
                Gap(context.spacing.lg),
              ],
              SizedBox(
                width: double.infinity,
                child: BaseButton(
                  onClick: _handleCreate,
                  label: widget.isForTodo ? 'Create todo' : 'Create task',
                  icon: FaIcon(
                    FontAwesomeIcons.plus,
                    color: context.colors.primaryWhite,
                    size: context.spacing.md,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
