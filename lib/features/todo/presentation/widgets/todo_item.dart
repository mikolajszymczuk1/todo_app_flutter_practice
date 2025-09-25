import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class TodoItem extends StatelessWidget {
  final int id;
  final String title;
  final String description;
  final int completedTasks;
  final int totalTasks;
  final ValueChanged<int> onDelete;

  const TodoItem({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.completedTasks,
    required this.totalTasks,
    required this.onDelete,
  });

  bool get todoIsCompleted => completedTasks / totalTasks == 1;

  @override
  Widget build(BuildContext context) => Hero(
    tag: 'todoDetails$id',
    child: Material(
      type: MaterialType.transparency,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(context.spacing.xmd),
            child: Container(
              width: context.spacing.xl2,
              height: context.spacing.xl2,
              decoration: BoxDecoration(
                color: context.colors.primaryWhite,
                border: Border.all(
                  color: todoIsCompleted
                      ? context.colors.secondaryContrast500
                      : context.colors.primaryGreen500,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(context.spacing.xmd),
              ),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  heightFactor: totalTasks == 0
                      ? 0
                      : completedTasks / totalTasks,
                  widthFactor: 1,
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: todoIsCompleted
                          ? context.colors.secondaryContrast500
                          : context.colors.primaryGreen500,
                      borderRadius: BorderRadius.circular(context.spacing.sm),
                    ),
                    child: todoIsCompleted
                        ? FaIcon(
                            FontAwesomeIcons.check,
                            color: context.colors.primaryWhite,
                            size: context.spacing.md,
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),
          Gap(context.spacing.xmd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.typography.headingNormal),
                Gap(context.spacing.xs),
                Text(description, style: context.typography.textNormal),
              ],
            ),
          ),
          IconButton(
            onPressed: () => onDelete(id),
            icon: FaIcon(
              FontAwesomeIcons.trash,
              size: context.spacing.md,
              color: context.colors.primaryDark.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    ),
  );
}
