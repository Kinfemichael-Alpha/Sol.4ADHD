import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../data/move_repository.dart';
import '../../logic/move_controller.dart';
import '../../logic/move_session.dart';
import 'just_start_screen.dart';
import 'move_focus_screen.dart';
import '../widgets/move_session_body.dart';

class MoveScreen extends StatefulWidget {
  const MoveScreen({super.key});

  @override
  State<MoveScreen> createState() => _MoveScreenState();
}

class _MoveScreenState extends State<MoveScreen> with WidgetsBindingObserver {
  MoveController? _controller;
  Timer? _ticker;
  final _goal = TextEditingController(text: '10');
  bool _justStartOpen = false;
  bool _focusOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    _controller = MoveController(MoveRepository(scope.store));
    _controller!.load().then((_) {
      if (mounted) _goal.text = '${_controller!.session.goal}';
    });
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _controller?.tick(),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null) return;
    if (state == AppLifecycleState.resumed) {
      unawaited(controller.onResume());
    } else {
      unawaited(controller.onBackground());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _goal.dispose();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final scope = AppScope.of(context);
    await _controller!.finish();
    scope.inbox.send(MiniAppHandoff(
      fromId: 'move',
      toId: 'habits',
      payload: _controller!.session.exercise.handoffPayload,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _focusOpen
              ? 'Focus'
              : _justStartOpen
                  ? 'Just 2 minutes'
                  : 'Move',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _focusOpen
          ? MoveFocusScreen(
              onBack: () => setState(() => _focusOpen = false),
            )
          : _justStartOpen
              ? JustStartScreen(
                  onBack: () => setState(() => _justStartOpen = false),
                )
              : MoveSessionBody(
                  controller: controller,
                  goalController: _goal,
                  onFinish: _finish,
                  onJustStart: () => setState(() => _justStartOpen = true),
                  onFocus: () => setState(() => _focusOpen = true),
                ),
    );
  }
}
