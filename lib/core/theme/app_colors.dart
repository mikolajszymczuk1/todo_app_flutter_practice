import 'package:flutter/material.dart';

class AppColors {
  static const primaryWhite = Color(0xFFFFFFFF);
  static const primaryDark = Color(0xFF2F3032);

  static const secondaryContrast500 = Color(0xFFD3C5DC);

  static const primaryGreen100 = Color(0xFFE7ECEF);
  static const primaryGreen300 = Color(0xFFD0EAE9);
  static const primaryGreen500 = Color(0xFFB9D9CC);
}

class AppColorsGroup {
  Color get primaryWhite => AppColors.primaryWhite;
  Color get primaryDark => AppColors.primaryDark;

  Color get secondaryContrast500 => AppColors.secondaryContrast500;

  Color get primaryGreen100 => AppColors.primaryGreen100;
  Color get primaryGreen300 => AppColors.primaryGreen300;
  Color get primaryGreen500 => AppColors.primaryGreen500;
}
