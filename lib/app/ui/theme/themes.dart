import 'package:flutter/material.dart';

class Themes {
  final lightTheme = ThemeData.light().copyWith(
    primaryColor: const Color(0xFF01DF71),
    scaffoldBackgroundColor: const Color(0xFFF7F9FB),
    colorScheme: const ColorScheme.light().copyWith(
      primary: const Color(0xFF01DF71),
      onPrimary: Colors.white,
      secondary: const Color(0xFF8BC34A),
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: Colors.black,
      error: Colors.red,
      onError: Colors.white,
    ),
    cardColor: Colors.white,
    shadowColor: Colors.grey,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    cardTheme: CardTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );

  final darkTheme = ThemeData.dark().copyWith(
    primaryColor: const Color(0xFF5FD18A),
    scaffoldBackgroundColor: const Color(0xFF181622),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF5FD18A),
      onPrimary: Color(0xFF181622),
      secondary: Color(0xFFE2F0D9),
      onSecondary: Color(0xFF46443B),
      surface: Color(0xFF2F2D3C),
      onSurface: Color(0xFFF5F5F5),
      error: Color(0xFFCD3D31),
      onError: Color(0xFFFBEAEA),
    ),
    shadowColor: Colors.grey,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    cardTheme: CardTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );
}
