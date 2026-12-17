import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../logic/work_together_session.dart';
import '../widgets/work_together_setup.dart';
import '../widgets/work_together_timeline.dart';

class WorkTogetherScreen extends StatefulWidget {
  const WorkTogetherScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<WorkTogetherScreen> createState() => _WorkTogetherScreenState();
}

class _WorkTogetherScreenState extends State<WorkTogetherScreen> {
  final _session = WorkTogetherSession(clock: DateTime.now);
  final _ticked = <int>{};
  Timer? _ticker;

  void _start(String task, int minutes) {
    _session.start(minutes: minutes, task: task);
    _ticker?.cancel();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
    setState(() {});
  }

  void _tick(int minute) => setState(
        () => _ticked.contains(minute)
            ? _ticked.remove(minute)
            : _ticked.add(minute),
      );

  void _stop() {
    _ticker?.cancel();
    _session.stop();
    _ticked.clear();
    setState(() {});
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_session.running) {
      return WorkTogetherSetup(onStart: _start, onBack: widget.onBack);
    }
    return WorkTogetherTimeline(
      session: _session,
      ticked: _ticked,
      onTick: _tick,
      onStop: _stop,
    );
  }
}
