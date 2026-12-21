import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';
import '../puzzle.dart';
import 'text_answer_view.dart';

/// Shows the digits for a few seconds, hides them, then asks for them back.
class MemoryView extends StatefulWidget {
  const MemoryView({super.key, required this.puzzle, required this.onSubmit});

  final Puzzle puzzle;
  final ValueChanged<String> onSubmit;

  @override
  State<MemoryView> createState() => _MemoryViewState();
}

class _MemoryViewState extends State<MemoryView> {
  Timer? _timer;
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(Duration(seconds: widget.puzzle.showSeconds), () {
      if (mounted) setState(() => _hidden = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hidden) {
      return TextAnswerView(onSubmit: widget.onSubmit, numeric: true, hint: 'Type the digits');
    }
    return Column(
      children: [
        Text(
          widget.puzzle.body,
          style: Theme.of(context).textTheme.displayMedium,
          semanticsLabel: widget.puzzle.body.split('').join(' '),
        ),
        const SizedBox(height: Spacing.md),
        Text('They hide in ${widget.puzzle.showSeconds} seconds.'),
      ],
    );
  }
}
