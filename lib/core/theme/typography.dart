import 'package:material_ui/material_ui.dart';

TextStyle lexend(double size, FontWeight weight, Color color, [double height = 1.3]) {
  return TextStyle(
    fontFamily: 'Lexend',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    fontVariations: [FontVariation('wght', weight.value.toDouble())],
  );
}

TextTheme buildTextTheme(Color color, Color muted) {
  return TextTheme(
    displayMedium: lexend(56, FontWeight.w600, color, 1.1),
    headlineMedium: lexend(28, FontWeight.w600, color),
    titleLarge: lexend(22, FontWeight.w600, color, 1.35),
    titleMedium: lexend(17, FontWeight.w600, color),
    bodyLarge: lexend(16, FontWeight.w400, color, 1.5),
    bodyMedium: lexend(14, FontWeight.w400, muted, 1.4),
    labelLarge: lexend(16, FontWeight.w600, color),
  );
}
