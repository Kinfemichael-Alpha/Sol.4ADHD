import 'package:material_ui/material_ui.dart';

import 'colors.dart';
import 'typography.dart';

ThemeData buildDarkTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: SolnestColors.nest,
    brightness: Brightness.dark,
  ).copyWith(
    primary: SolnestColors.sun,
    onPrimary: SolnestColors.ink,
    secondary: SolnestColors.sun,
    onSecondary: SolnestColors.ink,
    surface: SolnestColors.nightSurface,
    onSurface: SolnestColors.nightText,
    outline: SolnestColors.nightMuted,
    outlineVariant: SolnestColors.nightSurface,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: SolnestColors.ink,
    textTheme: buildTextTheme(SolnestColors.nightText, SolnestColors.nightMuted),
  );
}
