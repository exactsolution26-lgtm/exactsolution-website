import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light({TextTheme? textTheme}) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorSchemeSeed: const Color(0xFF2F6BFF),
    );

    return base.copyWith(
      textTheme: textTheme ?? base.textTheme,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
      ),
      cardTheme: CardTheme(
        elevation: 0,
        color: base.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: base.colorScheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
