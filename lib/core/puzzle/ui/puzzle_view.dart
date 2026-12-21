import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';
import '../puzzle.dart';
import '../puzzle_kind.dart';
import 'choice_view.dart';
import 'memory_view.dart';
import 'tap_order_view.dart';
import 'text_answer_view.dart';

/// One puzzle. Reports each full answer; tap order reports only success.
class PuzzleView extends StatelessWidget {
  const PuzzleView({super.key, required this.puzzle, required this.onAnswer});

  final Puzzle puzzle;
  final ValueChanged<bool> onAnswer;

  Widget _input() {
    switch (puzzle.kind) {
      case PuzzleKind.compare:
        return ChoiceView(options: puzzle.options, onPick: (o) => onAnswer(puzzle.check(o)));
      case PuzzleKind.tapOrder:
        return TapOrderView(puzzle: puzzle, onSolved: () => onAnswer(true));
      case PuzzleKind.memory:
        return MemoryView(puzzle: puzzle, onSubmit: (t) => onAnswer(puzzle.check(t)));
      default:
        return TextAnswerView(
          numeric: puzzle.kind != PuzzleKind.scramble,
          onSubmit: (t) => onAnswer(puzzle.check(t)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final showBody = puzzle.body.isNotEmpty && puzzle.kind != PuzzleKind.memory;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(puzzle.prompt, style: text.titleLarge, textAlign: TextAlign.center),
        if (showBody) ...[
          const SizedBox(height: Spacing.md),
          Text(puzzle.body, style: text.displaySmall, textAlign: TextAlign.center),
        ],
        const SizedBox(height: Spacing.lg),
        _input(),
      ],
    );
  }
}
