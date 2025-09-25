import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class CompletedTasksInfo extends StatelessWidget {
  final int completedTasks;
  final int totalTasks;
  final String title;

  const CompletedTasksInfo({
    super.key,
    required this.completedTasks,
    required this.totalTasks,
    required this.title,
  });

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: context.typography.headingNormal),
      const Spacer(),
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '$completedTasks / $totalTasks',
            style: context.typography.headingNormal,
          ),
          Gap(context.spacing.xs),
          Text('Completed tasks', style: context.typography.textNormal),
        ],
      ),
    ],
  );
}
