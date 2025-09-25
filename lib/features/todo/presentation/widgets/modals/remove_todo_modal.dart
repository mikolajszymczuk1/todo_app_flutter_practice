import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';
import 'package:todo_app/shared/widgets/base_button.dart';

class RemoveTodoModal extends StatelessWidget {
  final VoidCallback onRemove;

  const RemoveTodoModal({super.key, required this.onRemove});

  @override
  Widget build(BuildContext context) => Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(context.spacing.md),
    ),
    shadowColor: context.colors.primaryDark.withValues(alpha: 0.1),
    backgroundColor: context.colors.primaryWhite,
    child: Container(
      padding: EdgeInsets.all(context.spacing.lg),
      decoration: BoxDecoration(
        color: context.colors.primaryWhite,
        borderRadius: BorderRadius.circular(context.spacing.md),
        border: Border.all(color: context.colors.primaryGreen300, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Remove todo', style: context.typography.headingLarge),
          Gap(context.spacing.sm),
          Text(
            'Are you sure you want to delete this TODO?',
            style: context.typography.textNormal,
          ),
          const Gap(40),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              BaseButton(
                onClick: () => Navigator.of(context).pop(),
                label: 'Cancel',
              ),
              Gap(context.spacing.xmd),
              BaseButton(onClick: onRemove, label: 'Remove', outlined: true),
            ],
          ),
        ],
      ),
    ),
  );
}
