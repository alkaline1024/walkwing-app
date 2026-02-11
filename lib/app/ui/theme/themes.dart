import 'package:flutter/material.dart';
import 'package:walkwing/app/ui/theme/colors.dart';

class Themes {
  static const _inputDecorationTheme = InputDecorationTheme(
    hintStyle: TextStyle(
      color: AppColors.grey400,
      fontSize: 18,
      fontWeight: FontWeight.w400,
    ),
  );

  final lightTheme = ThemeData.light().copyWith(
    colorScheme: AppColors.lightColorScheme,
    textTheme: ThemeData.light().textTheme.apply(fontFamily: 'RobotoCondensed'),
    inputDecorationTheme: _inputDecorationTheme,
  );

  final darkTheme = ThemeData.dark().copyWith(
    colorScheme: AppColors.darkColorScheme,
    textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'RobotoCondensed'),
    scaffoldBackgroundColor: Colors.black,
    inputDecorationTheme: _inputDecorationTheme,
    cardTheme: const CardThemeData(color: AppColors.card),
  );
}
