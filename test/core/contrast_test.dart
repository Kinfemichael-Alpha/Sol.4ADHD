import 'package:flutter/material.dart' show Colors;
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/theme/colors.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  const minTextContrast = 4.5;

  test('body text on the light background meets WCAG AA', () {
    expect(contrast(SolnestColors.ink, SolnestColors.mist), greaterThanOrEqualTo(minTextContrast));
    expect(contrast(SolnestColors.muted, SolnestColors.mist), greaterThanOrEqualTo(minTextContrast));
    expect(contrast(SolnestColors.muted, Colors.white), greaterThanOrEqualTo(minTextContrast));
  });

  test('text on the sun and nest colors meets WCAG AA', () {
    expect(contrast(SolnestColors.ink, SolnestColors.sun), greaterThanOrEqualTo(minTextContrast));
    expect(contrast(Colors.white, SolnestColors.nest), greaterThanOrEqualTo(minTextContrast));
    expect(contrast(Colors.white, SolnestColors.nestDark), greaterThanOrEqualTo(minTextContrast));
  });

  test('text on the dark background meets WCAG AA', () {
    expect(contrast(SolnestColors.nightText, SolnestColors.ink), greaterThanOrEqualTo(minTextContrast));
    expect(contrast(SolnestColors.nightMuted, SolnestColors.nightSurface), greaterThanOrEqualTo(minTextContrast));
  });
}
