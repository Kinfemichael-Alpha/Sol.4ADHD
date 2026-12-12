import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../data/focus_session_repository.dart';
import '../../logic/focus_phase.dart';
import '../../logic/focus_session_controller.dart';
import '../widgets/focus_active_view.dart';
import '../widgets/focus_setup_view.dart';

class FocusSessionScreen extends StatefulWidget {
  const FocusSessionScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<FocusSessionScreen> createState() => _FocusSessionScreenState();
}

class _FocusSessionScreenState extends State<FocusSessionScreen> {
  FocusSessionController? _controller;
  final _taskController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = FocusSessionController(
      FocusSessionRepository(store),
      clock: widget.clock,
    );
    _controller = c;
    c.load();
  }

  @override
  void dispose() {
    _taskController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Focus Session',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.phase == FocusPhase.idle) {
            return FocusSetupView(
              controller: c,
              taskController: _taskController,
            );
          }
          return FocusActiveView(controller: c);
        },
      ),
    );
  }
}
