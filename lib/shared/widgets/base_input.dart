import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class BaseInput extends StatelessWidget {
  final String? hintText;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final bool noIcon;

  const BaseInput({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText,
    this.noIcon = false,
  });

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: context.colors.primaryDark.withValues(alpha: 0.1),
          blurRadius: 15,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: TextField(
      controller: controller,
      onChanged: onChanged,
      style: context.typography.textNormal,
      decoration: InputDecoration(
        hintText: hintText ?? 'Search todo ...',
        contentPadding: EdgeInsets.symmetric(
          vertical: context.spacing.md,
          horizontal: context.spacing.lg,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.spacing.xmd),
          borderSide: BorderSide(
            color: context.colors.primaryGreen300,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.spacing.xmd),
          borderSide: BorderSide(
            color: context.colors.primaryGreen300,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.spacing.xmd),
          borderSide: BorderSide(
            color: context.colors.primaryGreen300,
            width: 1,
          ),
        ),

        filled: true,
        fillColor: context.colors.primaryWhite,
        suffixIcon: noIcon
            ? null
            : Padding(
                padding: EdgeInsets.only(right: context.spacing.lg),
                child: FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  color: context.colors.primaryGreen500,
                  size: context.spacing.md,
                ),
              ),
        suffixIconConstraints: BoxConstraints(
          minHeight: context.spacing.md,
          minWidth: context.spacing.md,
        ),
      ),
    ),
  );
}
