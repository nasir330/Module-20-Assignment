import 'package:flutter/material.dart';

class AppTheme {
  /// Light Theme Data
  static final ThemeData lightTheme = ThemeData(
    colorSchemeSeed: Colors.green,

    /// text theme data
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 18),
      titleSmall: TextStyle(color: Colors.white),
    ),

    /// input decoration theme data
    inputDecorationTheme: const InputDecorationTheme(
      fillColor: Colors.white,
      filled: true,
      hintStyle: TextStyle(color: Colors.grey),
      border: OutlineInputBorder(borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
    ),

    /// filled button theme data
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 5),
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );

  /// Dark Theme Data
  static final ThemeData darkTheme = ThemeData(brightness: Brightness.dark);
}
