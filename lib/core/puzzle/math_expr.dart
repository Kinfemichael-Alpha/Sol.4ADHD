import 'dart:math';

import 'puzzle_kind.dart';
import 'puzzle_random.dart';

/// Arithmetic that grows with the level. Results are never negative.
Expr mathExpr(int level, Random r) {
  switch (clampLevel(level)) {
    case 1: {
      final a = between(r, 1, 9), b = between(r, 1, 9);
      if (r.nextBool()) return Expr('$a + $b', a + b);
      return Expr('${max(a, b)} − ${min(a, b)}', (a - b).abs());
    }
    case 2: {
      final a = between(r, 10, 49), b = between(r, 10, 49);
      if (r.nextBool()) return Expr('$a + $b', a + b);
      return Expr('${max(a, b)} − ${min(a, b)}', (a - b).abs());
    }
    case 3: {
      final a = between(r, 6, 12), b = between(r, 3, 9);
      return Expr('$a × $b', a * b);
    }
    case 4: {
      final a = between(r, 6, 15), b = between(r, 3, 9);
      final c = between(r, 10, min(40, a * b - 1));
      if (r.nextBool()) return Expr('$a × $b + $c', a * b + c);
      return Expr('$a × $b − $c', a * b - c);
    }
    default: {
      final a = between(r, 11, 39), b = between(r, 11, 39), c = between(r, 3, 9);
      final d = between(r, 10, min(99, (a + b) * c - 1));
      return Expr('($a + $b) × $c − $d', (a + b) * c - d);
    }
  }
}
