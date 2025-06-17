import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
    textTheme:
        GoogleFonts.robotoCondensedTextTheme(ThemeData.light().textTheme),
    inputDecorationTheme: _inputDecorationTheme,
  );

  final darkTheme = ThemeData.dark().copyWith(
    colorScheme: AppColors.darkColorScheme,
    textTheme: GoogleFonts.robotoCondensedTextTheme(ThemeData.dark().textTheme),
    scaffoldBackgroundColor: Colors.black,
    inputDecorationTheme: _inputDecorationTheme,
    cardTheme: const CardThemeData(color: AppColors.card),
  );
}
