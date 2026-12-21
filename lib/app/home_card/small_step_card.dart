import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/surface_card.dart';
import '../../mini_apps/first_step/data/first_step_repository.dart';
import 'current_step.dart';

/// Home card: "Today's small step". Shows the step the user is on in First
/// Step, or invites them to pick one. Reloads when the app comes back.
class SmallStepCard extends StatefulWidget {
  const SmallStepCard({
    super.key,
    required this.store,
    required this.onOpen,
    this.readAloud = false,
    this.onRead,
  });

  final KeyValueStore store;
  final VoidCallback onOpen;
  final bool readAloud;
  final ValueChanged<String>? onRead;

  @override
  State<SmallStepCard> createState() => _SmallStepCardState();
}

class _SmallStepCardState extends State<SmallStepCard> with WidgetsBindingObserver {
  String? _step;
  String? _task;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    await widget.store.refresh();
    final snapshot = await FirstStepRepository(widget.store).load();
    if (!mounted) return;
    setState(() {
      _step = currentStep(snapshot);
      _task = currentTask(snapshot);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final step = _step;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_task == null ? "Today's small step" : 'Welcome back', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          if (_task != null) Text('You were working on: $_task'),
          if (_task != null) const SizedBox(height: Spacing.xs),
          Text(step == null ? 'Pick one small step you can do today.' : 'Next tiny step: $step'),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            TextButton(
              onPressed: widget.onOpen,
              child: Text(step == null ? 'Pick a step' : 'Open First Step'),
            ),
            if (widget.readAloud && step != null && widget.onRead != null)
              IconButton(
                tooltip: 'Read aloud',
                onPressed: () => widget.onRead!(step),
                icon: const Icon(Icons.volume_up_outlined),
              ),
          ]),
        ],
      ),
    );
  }
}
