import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';
import '../puzzle.dart';

/// Tap numbers in the stated order. A wrong tap restarts the round.
class TapOrderView extends StatefulWidget {
  const TapOrderView({super.key, required this.puzzle, required this.onSolved});

  final Puzzle puzzle;
  final VoidCallback onSolved;

  @override
  State<TapOrderView> createState() => _TapOrderViewState();
}

class _TapOrderViewState extends State<TapOrderView> {
  int _next = 0;
  bool _slipped = false;

  void _tap(int number) {
    final order = widget.puzzle.order;
    if (number != order[_next]) {
      setState(() {
        _next = 0;
        _slipped = true;
      });
      return;
    }
    setState(() {
      _next++;
      _slipped = false;
    });
    if (_next == order.length) widget.onSolved();
  }

  @override
  Widget build(BuildContext context) {
    final done = widget.puzzle.order.take(_next).toSet();
    return Column(
      children: [
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          alignment: WrapAlignment.center,
          children: [
            for (final n in widget.puzzle.tiles)
              SizedBox(
                width: Spacing.tap + 8,
                height: Spacing.tap + 8,
                child: done.contains(n)
                    ? FilledButton.tonal(onPressed: null, child: Text('$n'))
                    : OutlinedButton(onPressed: () => _tap(n), child: Text('$n')),
              ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        Text(_slipped ? 'Wrong number. Start again from the beginning.' : ' '),
      ],
    );
  }
}
