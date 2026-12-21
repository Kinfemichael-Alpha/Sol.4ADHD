import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/puzzle/compare_puzzle.dart';
import 'package:solnest/core/puzzle/math_expr.dart';
import 'package:solnest/core/puzzle/puzzle_generator.dart';
import 'package:solnest/core/puzzle/puzzle_kind.dart';
import 'package:solnest/core/puzzle/scramble_puzzle.dart';

void main() {
  final generator = PuzzleGenerator(Random(7));

  test('every kind and level makes a solvable puzzle', () {
    for (final kind in PuzzleKind.values) {
      for (var level = 1; level <= 5; level++) {
        for (var i = 0; i < 60; i++) {
          final p = generator.of(kind, level);
          expect(p.prompt, isNotEmpty);
          if (kind == PuzzleKind.tapOrder) {
            expect(p.order.length, p.tiles.length);
            expect([...p.order]..sort(), [...p.tiles]..sort());
          } else {
            expect(p.check(p.answer), isTrue, reason: '$kind $level');
            expect(p.check('definitely wrong'), isFalse);
          }
        }
      }
    }
  });

  test('math results are never negative and grow with level', () {
    final r = Random(3);
    for (var level = 1; level <= 5; level++) {
      for (var i = 0; i < 300; i++) {
        expect(mathExpr(level, r).value, greaterThanOrEqualTo(0), reason: 'level $level');
      }
    }
    final easy = [for (var i = 0; i < 100; i++) mathExpr(1, r).value];
    final hard = [for (var i = 0; i < 100; i++) mathExpr(5, r).value];
    expect(hard.reduce(max), greaterThan(easy.reduce(max)));
  });

  test('compare has exactly one biggest option', () {
    expect(uniqueMaxIndex([3, 9, 4, 1]), 1);
    expect(uniqueMaxIndex([9, 9, 4, 1]), isNull);
    for (var level = 1; level <= 5; level++) {
      final p = generator.of(PuzzleKind.compare, level);
      expect(p.options.length, 4);
      expect(p.options, contains(p.answer));
    }
  });

  test('scramble never returns the word itself and keeps the letters', () {
    final r = Random(1);
    for (var i = 0; i < 100; i++) {
      final s = scramble('reminder', r);
      expect(s, isNot('reminder'));
      expect(s.split('')..sort(), 'reminder'.split('')..sort());
    }
  });

  test('tap order rules by level', () {
    expect(generator.of(PuzzleKind.tapOrder, 1).order, [1, 2, 3, 4]);
    expect(generator.of(PuzzleKind.tapOrder, 4).order.first, 10);
    expect(generator.of(PuzzleKind.tapOrder, 5).order.take(3), [1, 3, 5]);
  });

  test('memory shows more digits and for longer at higher levels', () {
    final low = generator.of(PuzzleKind.memory, 1);
    final high = generator.of(PuzzleKind.memory, 5);
    expect(low.answer.length, 3);
    expect(high.answer.length, 7);
    expect(high.showSeconds, greaterThan(low.showSeconds));
  });

  test('mix draws from the chosen kinds only and empty means all', () {
    for (var i = 0; i < 40; i++) {
      expect(generator.next({PuzzleKind.math}, 2).kind, PuzzleKind.math);
    }
    final seen = {for (var i = 0; i < 300; i++) generator.next({}, 3).kind};
    expect(seen.length, PuzzleKind.values.length);
  });

  test('answers ignore case and spaces', () {
    final p = generator.of(PuzzleKind.scramble, 2);
    expect(p.check('  ${p.answer.toUpperCase()} '), isTrue);
  });
}
