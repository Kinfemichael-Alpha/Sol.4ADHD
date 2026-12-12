import 'package:material_ui/material_ui.dart';

/// A soft tint that keeps theme text readable in both light and dark modes.
///
/// In light mode the original pastel tint is returned. In dark mode the tint is
/// blended into the surface so the theme's light text still has contrast.
Color adaptiveTint(BuildContext context, Color tint) {
  final theme = Theme.of(context);
  if (theme.brightness == Brightness.light) return tint;
  return Color.alphaBlend(tint.withOpacity(0.18), theme.colorScheme.surface);
}
