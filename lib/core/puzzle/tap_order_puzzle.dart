import 'dart:math';

import 'puzzle.dart';
import 'puzzle_kind.dart';

/// Tap the numbers in the stated order. Wrong taps are handled by the UI.
Puzzle tapOrderPuzzle(int level, Random r) {
  final l = level < 1 ? 1 : (level > 5 ? 5 : level);
  final count = 2 + l * 2;
  final ascending = [for (var i = 1; i <= count; i++) i];
  final String prompt;
  final List<int> order;
  if (l <= 3) {
    prompt = 'Tap the numbers from smallest to biggest';
    order = ascending;
  } else if (l == 4) {
    prompt = 'Tap the numbers from biggest to smallest';
    order = ascending.reversed.toList();
  } else {
    prompt = 'Tap the odd numbers first, then the even ones, smallest first';
    order = [...ascending.where((n) => n.isOdd), ...ascending.where((n) => n.isEven)];
  }
  return Puzzle(
    kind: PuzzleKind.tapOrder,
    level: level,
    prompt: prompt,
    tiles: [...ascending]..shuffle(r),
    order: order,
  );
}
