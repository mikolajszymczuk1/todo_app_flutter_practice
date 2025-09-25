import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class TodoFloatingButton extends StatelessWidget {
  final VoidCallback? onClick;

  const TodoFloatingButton({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: context.spacing.xl2,
    height: context.spacing.xl2,
    child: FloatingActionButton(
      elevation: 0,
      highlightElevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.spacing.xmd),
      ),
      onPressed: onClick,
      child: Container(
        width: context.spacing.xl2,
        height: context.spacing.xl2,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.colors.primaryGreen500,
          borderRadius: BorderRadius.circular(context.spacing.xmd),
          boxShadow: [
            BoxShadow(
              color: context.colors.primaryDark.withValues(alpha: 0.1),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FaIcon(
          FontAwesomeIcons.plus,
          size: context.spacing.md,
          color: context.colors.primaryWhite,
        ),
      ),
    ),
  );
}
