import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../data/move_focus_repository.dart';
import '../../logic/move_focus_timer.dart';
import '../widgets/move_focus_complete_view.dart';
import '../widgets/move_focus_running_view.dart';
import '../widgets/move_focus_setup_view.dart';

class MoveFocusScreen extends StatefulWidget {
  const MoveFocusScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<MoveFocusScreen> createState() => _MoveFocusScreenState();
}

class _MoveFocusScreenState extends State<MoveFocusScreen>
    with WidgetsBindingObserver {
  MoveFocusTimer? _timer;
  Timer? _ticker;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer != null) return;
    _timer = MoveFocusTimer(MoveFocusRepository(AppScope.of(context).store));
    unawaited(_restore());
  }

  Future<void> _restore() async {
    final timer = _timer!;
    final restored = await timer.restore();
    if (!mounted) return;
    _loading = false;
    if (restored && timer.phase == MoveFocusPhase.running) _startTicker();
    setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  void _refresh() {
    _timer!.refresh();
    if (_timer!.phase != MoveFocusPhase.running) _ticker?.cancel();
    if (mounted) setState(() {});
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _refresh());
  }

  Future<void> _start(String task) async {
    await _timer!.start(task: task);
    _startTicker();
    setState(() {});
  }

  Future<void> _done() async {
    await _timer!.clear();
    widget.onBack();
  }

  Future<void> _anotherRound() async {
    await _timer!.anotherRound();
    _startTicker();
    setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timer = _timer;
    if (_loading || timer == null) {
      return const Center(child: CircularProgressIndicator());
    }
    switch (timer.phase) {
      case MoveFocusPhase.setup:
        return MoveFocusSetupView(
          timer: timer,
          onStart: _start,
          onBack: widget.onBack,
        );
      case MoveFocusPhase.running:
        return MoveFocusRunningView(timer: timer);
      case MoveFocusPhase.complete:
        return MoveFocusCompleteView(
          onDone: _done,
          onAnotherRound: _anotherRound,
        );
    }
  }
}
