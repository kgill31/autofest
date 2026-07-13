import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFF123047);
  static const accentColor = Color(0xFFEE6C37);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor, primary: primaryColor, secondary: accentColor, surface: const Color(0xFFF7F8F6)),
    scaffoldBackgroundColor: const Color(0xFFF7F8F6),
    fontFamily: 'Roboto',
    appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0, backgroundColor: Color(0xFFF7F8F6), foregroundColor: primaryColor),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFDDE5E9))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFDDE5E9)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: primaryColor, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(foregroundColor: primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: accentColor, foregroundColor: Colors.white),
    navigationBarTheme: const NavigationBarThemeData(backgroundColor: Colors.white, indicatorColor: Color(0xFFE2EDF1), height: 70),
  );
}
