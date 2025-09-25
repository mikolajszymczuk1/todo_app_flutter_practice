import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class BaseButton extends StatelessWidget {
  final String? label;
  final Widget? icon;
  final Function() onClick;
  final bool outlined;

  const BaseButton({
    super.key,
    this.label,
    required this.onClick,
    this.icon,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final Widget child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (label != null)
          Text(
            label!,
            style: context.typography.textMedium.copyWith(
              color: outlined
                  ? context.colors.primaryGreen500
                  : context.colors.primaryWhite,
            ),
          ),
        if (icon != null) ...[
          if (label != null) Gap(context.spacing.sm),
          icon!,
        ],
      ],
    );

    final OutlinedBorder? shape = label == null ? const CircleBorder() : null;

    final EdgeInsetsGeometry padding = EdgeInsets.symmetric(
      horizontal: label != null ? context.spacing.md : context.spacing.xmd,
      vertical: context.spacing.xmd,
    );

    return outlined
        ? OutlinedButton(
            onPressed: onClick,
            style: OutlinedButton.styleFrom(
              padding: padding,
              shape: shape,
              side: BorderSide(color: context.colors.primaryGreen300, width: 1),
            ),
            child: child,
          )
        : FilledButton(
            onPressed: onClick,
            style: FilledButton.styleFrom(
              backgroundColor: context.colors.primaryGreen500,
              padding: padding,
              shape: shape,
            ),
            child: child,
          );
  }
}
