import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/shared/widgets/base_checkbox.dart';

class TodoTaskItem extends StatelessWidget {
  final String taskText;
  final bool isCompleted;
  final VoidCallback onDelete;
  final ValueChanged<bool?> onChanged;

  const TodoTaskItem({
    super.key,
    required this.taskText,
    required this.isCompleted,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FaIcon(
          FontAwesomeIcons.gripVertical,
          color: context.colors.primaryDark,
          size: context.spacing.md,
        ),
        Gap(context.spacing.md),
        BaseCheckbox(value: isCompleted, onChanged: onChanged),
        Gap(context.spacing.xmd),
        Text(taskText, style: context.typography.textMedium),
        const Spacer(),
        GestureDetector(
          onTap: onDelete,
          child: FaIcon(
            FontAwesomeIcons.trash,
            color: context.colors.primaryDark.withValues(alpha: 0.6),
            size: context.spacing.md,
          ),
        ),
      ],
    ),
  );
}
