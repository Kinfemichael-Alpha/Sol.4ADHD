import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../core/transition/transition_repository.dart';
import '../../core/transition/transition_state.dart';
import '../home_card/current_step.dart';
import '../../mini_apps/first_step/data/first_step_repository.dart';

/// Remembers the current task when the app goes to the background.
class TransitionListener extends StatefulWidget {
  const TransitionListener({super.key, required this.store, required this.child});

  final KeyValueStore store;
  final Widget child;

  @override
  State<TransitionListener> createState() => _TransitionListenerState();
}

class _TransitionListenerState extends State<TransitionListener>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _remember();
    }
  }

  Future<void> _remember() async {
    await widget.store.refresh();
    final snapshot = await FirstStepRepository(widget.store).load();
    final title = snapshot.task.trim();
    if (title.isEmpty) return;
    final step = currentStep(snapshot) ?? '';
    await TransitionRepository(widget.store).saveReentry(
      TransitionState(title: title, step: step, at: DateTime.now()),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
