import 'package:flutter/material.dart';
import 'package:todo_app/core/theme/app_colors.dart';
import 'package:todo_app/core/theme/app_spacing.dart';
import 'package:todo_app/core/theme/app_typography.dart';

extension ContextExtensions on BuildContext {
  AppColorsGroup get colors => AppColorsGroup();
  AppSpacingGroup get spacing => AppSpacingGroup();
  AppTypographyGroup get typography => AppTypographyGroup();
}
