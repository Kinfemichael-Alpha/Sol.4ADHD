import 'dart:math';

import 'puzzle.dart';
import 'puzzle_kind.dart';
import 'puzzle_random.dart';

Puzzle _make(int level, List<int> shown, int next) => Puzzle(
      kind: PuzzleKind.sequence,
      level: level,
      prompt: 'What comes next?',
      body: '${shown.join(', ')}, ?',
      answer: '$next',
    );

List<int> _series(int count, int Function(int) term) => [for (var i = 0; i < count; i++) term(i)];

Puzzle sequencePuzzle(int level, Random r) {
  switch (clampLevel(level)) {
    case 1: {
      final s = between(r, 1, 10), d = between(r, 2, 5);
      return _make(level, _series(4, (i) => s + i * d), s + 4 * d);
    }
    case 2: {
      if (r.nextBool()) {
        final s = between(r, 40, 90), d = between(r, 3, 9);
        return _make(level, _series(4, (i) => s - i * d), s - 4 * d);
      }
      final s = between(r, 5, 30), d = between(r, 6, 12);
      return _make(level, _series(4, (i) => s + i * d), s + 4 * d);
    }
    case 3: {
      final s = between(r, 1, 4), m = between(r, 2, 3);
      int power(int i) => i == 0 ? s : s * pow(m, i).toInt();
      return _make(level, _series(4, power), power(4));
    }
    case 4: {
      if (r.nextBool()) {
        final k = between(r, 2, 6);
        return _make(level, _series(4, (i) => (k + i) * (k + i)), (k + 4) * (k + 4));
      }
      final s = between(r, 1, 10), a = between(r, 2, 5), b = between(r, 6, 9);
      int alt(int i) => s + (i + 1) ~/ 2 * a + i ~/ 2 * b;
      return _make(level, _series(5, alt), alt(5));
    }
    default: {
      if (r.nextBool()) {
        final a = between(r, 1, 5), b = between(r, 2, 6);
        final list = [a, b];
        while (list.length < 6) {
          list.add(list[list.length - 1] + list[list.length - 2]);
        }
        return _make(level, list.sublist(0, 5), list[5]);
      }
      final s = between(r, 1, 10), d = between(r, 1, 3);
      int growing(int i) => s + i * d + i * (i - 1) ~/ 2;
      return _make(level, _series(5, growing), growing(5));
    }
  }
}
