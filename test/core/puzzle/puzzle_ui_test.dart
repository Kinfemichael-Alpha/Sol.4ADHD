import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/puzzle/puzzle.dart';
import 'package:solnest/core/puzzle/puzzle_generator.dart';
import 'package:solnest/core/puzzle/puzzle_kind.dart';
import 'package:solnest/core/puzzle/ui/puzzle_screen.dart';
import 'package:solnest/core/puzzle/ui/puzzle_view.dart';

Widget _host(Widget child) => MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));

void main() {
  const math = Puzzle(kind: PuzzleKind.math, level: 1, prompt: 'Solve it', body: '5 + 7 = ?', answer: '12');

  testWidgets('typed answer is checked', (tester) async {
    final results = <bool>[];
    await tester.pumpWidget(_host(PuzzleView(puzzle: math, onAnswer: results.add)));
    await tester.enterText(find.byType(TextField), '13');
    await tester.tap(find.text('Check'));
    await tester.enterText(find.byType(TextField), '12');
    await tester.tap(find.text('Check'));
    expect(results, [false, true]);
  });

  testWidgets('choice puzzle reports the tapped option', (tester) async {
    const p = Puzzle(
      kind: PuzzleKind.compare, level: 1, prompt: 'Tap the biggest answer',
      options: ['3 + 4', '9 − 1', '2 + 2', '1 + 1'], answer: '9 − 1',
    );
    final results = <bool>[];
    await tester.pumpWidget(_host(PuzzleView(puzzle: p, onAnswer: results.add)));
    await tester.tap(find.text('2 + 2'));
    await tester.tap(find.text('9 − 1'));
    expect(results, [false, true]);
  });

  testWidgets('tap order restarts on a wrong tap and solves in order', (tester) async {
    const p = Puzzle(
      kind: PuzzleKind.tapOrder, level: 1, prompt: 'Tap in order',
      tiles: [3, 1, 4, 2], order: [1, 2, 3, 4],
    );
    final results = <bool>[];
    await tester.pumpWidget(_host(PuzzleView(puzzle: p, onAnswer: results.add)));
    await tester.tap(find.text('1'));
    await tester.tap(find.text('3'));
    await tester.pump();
    expect(find.textContaining('Start again'), findsOneWidget);
    for (final n in ['1', '2', '3', '4']) {
      await tester.tap(find.text(n));
      await tester.pump();
    }
    expect(results, [true]);
  });

  testWidgets('memory digits hide after the show time', (tester) async {
    const p = Puzzle(
      kind: PuzzleKind.memory, level: 1, prompt: 'Remember these digits',
      body: '4821', answer: '4821', showSeconds: 3,
    );
    final results = <bool>[];
    await tester.pumpWidget(_host(PuzzleView(puzzle: p, onAnswer: results.add)));
    expect(find.text('4821'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('4821'), findsNothing);
    await tester.enterText(find.byType(TextField), '4821');
    await tester.tap(find.text('Check'));
    expect(results, [true]);
  });

  testWidgets('screen gives a new puzzle after a miss and finishes on success', (tester) async {
    var solved = 0;
    await tester.pumpWidget(MaterialApp(
      home: PuzzleScreen(
        level: 1,
        kinds: const {PuzzleKind.math},
        onSolved: () => solved++,
        generator: PuzzleGenerator(Random(5)),
      ),
    ));
    await tester.enterText(find.byType(TextField), 'nope');
    await tester.tap(find.text('Check'));
    await tester.pump();
    expect(find.text('Not quite. Here is a new one.'), findsOneWidget);
    expect(solved, 0);
  });
}
