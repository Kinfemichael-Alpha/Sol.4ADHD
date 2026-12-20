import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../data/duration_memory.dart';
import '../../logic/timer_controller.dart';

/// "Your timers usually run N min", shown once enough timers have finished.
class TypicalLine extends StatefulWidget {
  const TypicalLine({super.key, required this.memory, required this.controller});

  final DurationMemory? memory;
  final TimerController controller;

  @override
  State<TypicalLine> createState() => _TypicalLineState();
}

class _TypicalLineState extends State<TypicalLine> {
  int? _typical;
  bool _wasFinished = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChange);
    _load();
  }

  void _onChange() {
    final finished = widget.controller.finished;
    if (finished && !_wasFinished) _load();
    _wasFinished = finished;
  }

  Future<void> _load() async {
    final memory = widget.memory;
    if (memory == null) return;
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final typical = typicalMinutes(await memory.load());
    if (mounted) setState(() => _typical = typical);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_typical == null) return const SizedBox.shrink();
    return Text(
      'Your timers usually run $_typical min',
      style: lexend(13, FontWeight.w400, SolnestColors.nightMuted),
    );
  }
}
