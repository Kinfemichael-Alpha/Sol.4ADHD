import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/just_start_timer.dart';
import '../../logic/spoken_remaining.dart';
import '../widgets/just_start_timer_controls.dart';

class JustStartScreen extends StatefulWidget {
  const JustStartScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<JustStartScreen> createState() => _JustStartScreenState();
}

class _JustStartScreenState extends State<JustStartScreen>
    with WidgetsBindingObserver {
  late final JustStartTimer _timer = JustStartTimer(clock: DateTime.now);
  final _task = TextEditingController();
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  void _refresh() {
    _timer.refresh();
    if (_timer.phase != JustStartPhase.running) _ticker?.cancel();
    if (mounted) setState(() {});
  }

  void _start() {
    _timer.start(task: _task.text);
    _startTicker();
    setState(() {});
  }

  void _keepGoing() {
    _timer.keepGoing();
    _startTicker();
    setState(() {});
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _refresh());
  }

  void _stop() {
    _timer.stop();
    _ticker?.cancel();
    setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _task.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        TextField(
          controller: _task,
          maxLength: 100,
          enabled: _timer.phase == JustStartPhase.idle,
          decoration: const InputDecoration(
            labelText: 'What would you like to start?',
            counterText: '',
          ),
        ),
        const SizedBox(height: Spacing.xl),
        Semantics(
          label: _timer.phase == JustStartPhase.running
              ? spokenRemaining(Duration(seconds: _timer.remainingSeconds))
              : _timer.clockText,
          excludeSemantics: true,
          child: Column(
            children: [
              Center(child: Text(_timer.clockText, style: text.displayLarge)),
              if (_timer.phase == JustStartPhase.running)
                Center(
                  child: Text(
                    spokenRemaining(Duration(seconds: _timer.remainingSeconds)),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.lg),
        JustStartTimerControls(
          phase: _timer.phase,
          onStart: _start,
          onStop: _stop,
          onKeepGoing: _keepGoing,
          onBack: widget.onBack,
        ),
      ],
    );
  }
}
