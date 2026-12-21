import 'dart:math';

import 'math_expr.dart';
import 'puzzle.dart';
import 'puzzle_kind.dart';
import 'puzzle_random.dart';

/// Index of the single largest value, or null when the maximum is tied.
int? uniqueMaxIndex(List<int> values) {
  final top = values.reduce(max);
  if (values.where((v) => v == top).length != 1) return null;
  return values.indexOf(top);
}

Puzzle comparePuzzle(int level, Random r) {
  for (var tries = 0; tries < 100; tries++) {
    final exprs = [for (var i = 0; i < 4; i++) mathExpr(level, r)];
    final best = uniqueMaxIndex([for (final e in exprs) e.value]);
    if (best == null) continue;
    return Puzzle(
      kind: PuzzleKind.compare,
      level: level,
      prompt: 'Tap the biggest answer',
      options: [for (final e in exprs) e.text],
      answer: exprs[best].text,
    );
  }
  final a = between(r, 1, 9);
  return Puzzle(
    kind: PuzzleKind.compare,
    level: level,
    prompt: 'Tap the biggest answer',
    options: ['$a', '${a + 1}', '${a + 2}', '${a + 3}'],
    answer: '${a + 3}',
  );
}
