import 'dart:math';

import 'compare_puzzle.dart';
import 'math_puzzle.dart';
import 'memory_puzzle.dart';
import 'puzzle.dart';
import 'puzzle_kind.dart';
import 'scramble_puzzle.dart';
import 'sequence_puzzle.dart';
import 'tap_order_puzzle.dart';

class PuzzleGenerator {
  PuzzleGenerator([Random? random]) : _random = random ?? Random();

  final Random _random;

  /// A random puzzle from [kinds] (all kinds when empty) at [level] 1-5.
  Puzzle next(Set<PuzzleKind> kinds, int level) {
    final pool = kinds.isEmpty ? PuzzleKind.values : kinds.toList();
    return of(pool[_random.nextInt(pool.length)], level);
  }

  Puzzle of(PuzzleKind kind, int level) {
    final l = clampLevel(level);
    switch (kind) {
      case PuzzleKind.math:
        return mathPuzzle(l, _random);
      case PuzzleKind.sequence:
        return sequencePuzzle(l, _random);
      case PuzzleKind.memory:
        return memoryPuzzle(l, _random);
      case PuzzleKind.scramble:
        return scramblePuzzle(l, _random);
      case PuzzleKind.compare:
        return comparePuzzle(l, _random);
      case PuzzleKind.tapOrder:
        return tapOrderPuzzle(l, _random);
    }
  }
}
