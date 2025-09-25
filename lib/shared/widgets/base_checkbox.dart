import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class BaseCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const BaseCheckbox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => onChanged(!value),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: context.spacing.lg,
      height: context.spacing.lg,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.spacing.sm),
        border: Border.all(
          color: value
              ? context.colors.secondaryContrast500
              : context.colors.primaryGreen500,
          width: 1,
        ),
        color: value
            ? context.colors.secondaryContrast500
            : context.colors.primaryWhite,
      ),
      child: value
          ? FaIcon(
              FontAwesomeIcons.check,
              color: context.colors.primaryWhite,
              size: context.spacing.xmd,
            )
          : null,
    ),
  );
}
