import 'package:flutter/material.dart';
import 'package:todo_app/core/extensions/context_extensions.dart';

class BaseUtils {
  static void showSnackBarMessage(BuildContext context, String message) {
    final SnackBar snackBar = SnackBar(
      content: Text(
        message,
        style: context.typography.textMedium.copyWith(
          color: context.colors.primaryWhite,
        ),
      ),
      backgroundColor: context.colors.primaryDark,
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(context.spacing.md),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.spacing.xmd),
      ),
      clipBehavior: Clip.none,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static bool isIOS(BuildContext context) {
    final platform = Theme.of(context).platform;
    return platform == TargetPlatform.iOS;
  }
}
