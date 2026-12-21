import 'dart:math';

import 'puzzle.dart';
import 'puzzle_kind.dart';
import 'puzzle_random.dart';

/// Digits are shown briefly, then the user types them back.
Puzzle memoryPuzzle(int level, Random r) {
  final length = clampLevel(level) + 2;
  final digits = [for (var i = 0; i < length; i++) between(r, i == 0 ? 1 : 0, 9)].join();
  return Puzzle(
    kind: PuzzleKind.memory,
    level: level,
    prompt: 'Remember these digits',
    body: digits,
    answer: digits,
    showSeconds: 2 + clampLevel(level),
  );
}
