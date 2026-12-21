import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';
import '../puzzle.dart';
import '../puzzle_generator.dart';
import '../puzzle_kind.dart';
import 'puzzle_view.dart';

/// Full-screen puzzle. A wrong answer brings a fresh puzzle. Back is
/// blocked unless [allowCancel], so a puzzle alarm cannot be waved away.
class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({
    super.key,
    required this.level,
    required this.kinds,
    required this.onSolved,
    this.title = 'Solve it to continue',
    this.allowCancel = false,
    this.generator,
  });

  final int level;
  final Set<PuzzleKind> kinds;
  final VoidCallback onSolved;
  final String title;
  final bool allowCancel;
  final PuzzleGenerator? generator;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  late final PuzzleGenerator _generator = widget.generator ?? PuzzleGenerator();
  late Puzzle _puzzle = _generator.next(widget.kinds, widget.level);
  int _round = 0;
  bool _missed = false;

  void _answer(bool correct) {
    if (correct) return widget.onSolved();
    setState(() {
      _puzzle = _generator.next(widget.kinds, widget.level);
      _round++;
      _missed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return PopScope(
      canPop: widget.allowCancel,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: widget.allowCancel,
          title: Text(widget.title, style: text.titleMedium),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.screen),
            child: Column(
              children: [
                Text(_missed ? 'Not quite. Here is a new one.' : levelNames[clampLevel(widget.level)]),
                const SizedBox(height: Spacing.lg),
                PuzzleView(key: ValueKey(_round), puzzle: _puzzle, onAnswer: _answer),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
