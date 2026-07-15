import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: Colors.black,
      colorScheme: base.colorScheme.copyWith(
        surface: Color(0xFF121212),
        primary: Color(0XFFBB86FC),
        secondary: Color(0XFF8C8C90),
        error: Color(0xFFB9666D),
      )
    );
  }
}