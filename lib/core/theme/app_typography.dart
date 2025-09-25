import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/theme/app_colors.dart';
import 'package:todo_app/core/theme/app_spacing.dart';

class AppTypography {
  static TextStyle get headingNormal => GoogleFonts.rubik(
    fontSize: AppSpacing.md,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
  );

  static TextStyle get headingLarge => GoogleFonts.rubik(
    fontSize: AppSpacing.lg,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
  );

  static TextStyle get textNormal => GoogleFonts.inter(
    fontSize: AppSpacing.xmd,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryDark,
  );

  static TextStyle get textMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
  );
}

class AppTypographyGroup {
  TextStyle get headingNormal => AppTypography.headingNormal;
  TextStyle get headingLarge => AppTypography.headingLarge;
  TextStyle get textNormal => AppTypography.textNormal;
  TextStyle get textMedium => AppTypography.textMedium;
}
