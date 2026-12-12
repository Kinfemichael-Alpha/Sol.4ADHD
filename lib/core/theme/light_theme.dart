import 'package:material_ui/material_ui.dart';

import 'colors.dart';
import 'typography.dart';

ThemeData buildLightTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: SolnestColors.nest,
    brightness: Brightness.light,
  ).copyWith(
    primary: SolnestColors.nest,
    onPrimary: Colors.white,
    secondary: SolnestColors.sun,
    onSecondary: SolnestColors.ink,
    surface: Colors.white,
    onSurface: SolnestColors.ink,
    outline: SolnestColors.outline,
    outlineVariant: SolnestColors.line,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: SolnestColors.mist,
    textTheme: buildTextTheme(SolnestColors.ink, SolnestColors.muted),
  );
}
