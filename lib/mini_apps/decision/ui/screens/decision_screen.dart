import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../data/decision_repository.dart';
import '../../logic/decision_controller.dart';
import '../../logic/decision_rules.dart';
import '../../logic/decision_timer.dart';
import '../widgets/decision_scaffold.dart';

class DecisionScreen extends StatefulWidget {
  const DecisionScreen({super.key});

  @override
  State<DecisionScreen> createState() => _DecisionScreenState();
}

class _DecisionScreenState extends State<DecisionScreen>
    with WidgetsBindingObserver {
  DecisionController? _controller;
  late final DecisionTimer _timer;
  int _index = 0;
  int _seconds = pickSeconds;
  String? _picked;
  String? _note;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    _controller = DecisionController(
      DecisionRepository(AppScope.of(context).store),
    );
    _timer = DecisionTimer(onExpired: _onTimeout);
    _timer.addListener(_timerChanged);
    _controller!.load().then((_) {
      if (mounted) _timer.start();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _timer.pause();
      return;
    }
    if (state == AppLifecycleState.resumed && _note == null) _timer.resume();
  }

  void _timerChanged() {
    if (mounted) setState(() => _seconds = _timer.seconds);
  }

  void _onTimeout() {
    final items = _controller!.items;
    if (_index >= items.length) return;
    final choice = chooseFor(items[_index]);
    setState(() {
      _picked = choice;
      _note = timedOutLine(choice);
    });
  }

  void _select(int index) {
    if (_index == index && _note == null) return;
    setState(() {
      _index = index;
      _picked = null;
      _note = null;
    });
    _timer.start();
  }

  void _pick(String option) {
    _timer.pause();
    setState(() {
      _picked = option;
      _note = pickedLine(option);
    });
  }

  void _setUsual(String? value) {
    final controller = _controller!;
    if (_index >= controller.items.length) return;
    controller.setUsual(controller.items[_index].id, value);
  }

  void _handoff(String option) {
    final scope = AppScope.of(context);
    scope.inbox.send(MiniAppHandoff(
      fromId: 'decision', toId: 'first_step', payload: option));
    scope.openMiniApp(context, 'first_step');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DecisionScaffold(
        controller: _controller!, index: _index, seconds: _seconds, note: _note,
        picked: _picked, onSelect: _select, onPick: _pick, onUsual: _setUsual,
        onAdd: _controller!.add, onUse: _handoff,
      );
}
