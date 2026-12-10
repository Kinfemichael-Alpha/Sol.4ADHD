import 'package:flutter/material.dart';

TextTheme buildTextTheme(Color color, Color muted) {
  TextStyle style(double size, FontWeight weight, Color c, [double height = 1.3]) =>
      TextStyle(fontSize: size, fontWeight: weight, color: c, height: height);
  return TextTheme(
    headlineMedium: style(28, FontWeight.w600, color),
    titleLarge: style(22, FontWeight.w600, color, 1.35),
    titleMedium: style(17, FontWeight.w600, color),
    bodyLarge: style(16, FontWeight.w400, color, 1.5),
    bodyMedium: style(14, FontWeight.w400, muted, 1.4),
    labelLarge: style(16, FontWeight.w600, color),
  );
}
