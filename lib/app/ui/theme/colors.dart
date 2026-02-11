import 'package:flutter/material.dart';

abstract final class AppColors {
  static const black1 = Color(0xFF101010);
  static const white1 = Color(0xFFF7F9FB);
  static const grey1 = Color(0xFFF2F2F2);
  static const grey2 = Color(0xFF4D4D4D);
  static const grey3 = Color(0xFFA4A4A4);
  static const grey400 = Color(0xFF98A2B3);
  static const gold = Color(0xFFE9B10D);
  static const warning = Color(0xFFFFCC00);
  static const warningContainer = Color(0xFF3A3125);
  static const warningBorder = Color(0xFF4A3B28);
  static const warningSurface = Color(0xFF161616);
  static const whiteTransparent = Color(
    0x4DFFFFFF,
  ); // Figma rgba(255, 255, 255, 0.3)
  static const blackTransparent = Color(0x4D000000);
  static const card = Color(0xFF191919);

  static const missionScan = Color(0xFF2B7FFF);
  static const missionQuestion = Color(0xFFAD46FF);

  static const missionScanLight = Color(0xFF51A2FF);
  static const missionQuestionLight = Color(0xFFC27AFF);

  static const missionRequired = Color(0xFFFF6467);


  static const lightColorScheme = ColorScheme.light(
    primary: AppColors.black1,
    onPrimary: AppColors.white1,
    secondary: AppColors.black1,
    onSecondary: AppColors.white1,
    onSurface: AppColors.black1,
    error: Colors.white,
    onError: Colors.red,
  );

  static const darkColorScheme = ColorScheme.dark(
    primary: Color(0xFF01DF71),
    onPrimary: Color(0xFF100C1A),
    secondary: Color(0xFFE9B10D),
    onSecondary: Color(0xFF010516),
    surface: Color(0xFF1F292B),
    onSurface: Color(0xFFF7F9FB),
    error: Colors.red,
    onError: Colors.white,
  );
}
