import 'dart:math';

int between(Random random, int low, int high) => low + random.nextInt(high - low + 1);

/// An expression shown to the user and the number it equals.
class Expr {
  const Expr(this.text, this.value);

  final String text;
  final int value;
}
