import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../core/transition/transition_repository.dart';
import '../../core/transition/transition_rules.dart';
import '../../core/widgets/surface_card.dart';
import '../home_card/current_step.dart';
import '../../mini_apps/first_step/data/first_step_repository.dart';

/// Re-entry and "what's next" bridge. Facts only, dismissible.
class TransitionCard extends StatefulWidget {
  const TransitionCard({super.key, required this.store});

  final KeyValueStore store;

  @override
  State<TransitionCard> createState() => _TransitionCardState();
}

class _TransitionCardState extends State<TransitionCard>
    with WidgetsBindingObserver {
  String? _line;
  bool _fromTimer = false;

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
    final repo = TransitionRepository(widget.store);
    final next = await repo.loadNext();
    final snapshot = await FirstStepRepository(widget.store).load();
    final step = currentStep(snapshot);
    if (!mounted) return;
    if (next != null) {
      setState(() {
        _line = nextActionLine(step);
        _fromTimer = true;
      });
      return;
    }
    final reentry = await repo.loadReentry();
    if (!mounted) return;
    if (reentry == null || reentry.title.trim().isEmpty) {
      setState(() => _line = null);
      return;
    }
    setState(() {
      _line = reentryLine(reentry.title, reentry.step);
      _fromTimer = false;
    });
  }

  Future<void> _dismiss() async {
    final repo = TransitionRepository(widget.store);
    if (_fromTimer) {
      await repo.clearNext();
    } else {
      await repo.clearReentry();
    }
    if (mounted) setState(() => _line = null);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final line = _line;
    if (line == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SurfaceCard(
        child: Row(children: [
          Expanded(child: Text(line)),
          IconButton(
            tooltip: 'Dismiss',
            onPressed: _dismiss,
            icon: const Icon(Icons.close),
          ),
        ]),
      ),
    );
  }
}
