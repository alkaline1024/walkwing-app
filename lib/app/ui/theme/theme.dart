import 'package:flutter/material.dart';

class WalkWingTheme {
  static const Color _neonGreen = Color(0xFF00FF9D);
  static const Color _deepBlueBg = Color(0xFF101828);
  static const Color _darkerBg = Color(0xFF1C212D);
  static const Color _textSecondary = Color(0xFF94A3B8);
  static const Color _accent = Color(0xFF3B82F6); // blue-500

  static const BoxDecoration appBackgroundDecoration = BoxDecoration(
    color: Color(0xFF000000),
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF000000), Color(0xFF101827)],
    ),
  );

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0x00000000),
      disabledColor: const Color(0xFF9E9E9E), // Inactive Text

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      colorScheme: const ColorScheme.dark(
        primary: _neonGreen,
        onPrimary: Colors.black,
        secondary: _darkerBg,
        onSecondary: _textSecondary,
        tertiary: Color(0xFFFF6B35),
        tertiaryContainer: _darkerBg,
        onSurface: Colors.white,
        surface: _deepBlueBg,
        surfaceBright: Color(0xFF1E2939),
        surfaceContainer: _deepBlueBg,
        surfaceContainerHigh: Color(0xFF2A2E35),
        surfaceContainerHighest: Color(0xFF2A2E35),
        surfaceContainerLow: Color(0xFF1E2939),
        surfaceContainerLowest: Color(0xFF1E2939),
        onSurfaceVariant: _textSecondary,
        outline: Color(0xFF2A2E35), // Inactive Border
        error: Colors.red,
        onError: Colors.white,
        surfaceTint: _accent,
      ),

      textTheme: ThemeData.dark()
          .textTheme
          .apply(
            fontFamily: 'RobotoCondensed',
          )
          .copyWith(
            displayLarge: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
            bodyMedium: const TextStyle(color: Colors.white, fontSize: 16),
            labelLarge:
                const TextStyle(color: _neonGreen, fontWeight: FontWeight.w600),
            labelMedium: const TextStyle(color: _textSecondary),
          ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _deepBlueBg,
        hintStyle: const TextStyle(color: _textSecondary),
        labelStyle: const TextStyle(color: Colors.white),
        prefixIconColor: _textSecondary,
        suffixIconColor: _textSecondary,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _darkerBg, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _darkerBg, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _neonGreen, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
      ),

      cardTheme: CardThemeData(
        color: _deepBlueBg,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _neonGreen,
          foregroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 54),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          elevation: 0,
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: _darkerBg,
        thickness: 1,
        indent: 10,
        endIndent: 10,
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.black,
        indicatorColor: _neonGreen.withOpacity(0.2),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(color: _neonGreen);
          }
          return const TextStyle(color: Colors.white54);
        }),
      ),
    );
  }
}
