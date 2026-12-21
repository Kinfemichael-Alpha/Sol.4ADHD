import 'dart:math';

import 'math_expr.dart';
import 'puzzle.dart';
import 'puzzle_kind.dart';

Puzzle mathPuzzle(int level, Random r) {
  final e = mathExpr(level, r);
  return Puzzle(
    kind: PuzzleKind.math,
    level: level,
    prompt: 'Solve it',
    body: '${e.text} = ?',
    answer: '${e.value}',
  );
}
