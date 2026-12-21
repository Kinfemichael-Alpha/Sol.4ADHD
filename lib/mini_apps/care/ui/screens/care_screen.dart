import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/care_repository.dart';
import '../../logic/care_controller.dart';
import '../widgets/care_routine_card.dart';
import '../widgets/refill_card.dart';
import '../widgets/wind_down_card.dart';

class CareScreen extends StatefulWidget {
  const CareScreen({super.key});

  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  CareController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = AppScope.of(context).store;
    _controller = CareController(CareRepository(store))..load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Care', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Gentle cues for your body. No guilt.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            for (final r in c.routines) ...[
              CareRoutineCard(
                routine: r,
                todayCount: c.todayCount(r.id),
                lastDone: c.lastDone(r.id),
                onToggle: (v) => c.toggle(r.id, v),
                onDone: () => c.markDone(r.id),
              ),
              const SizedBox(height: Spacing.sm),
            ],
            const SizedBox(height: Spacing.md),
            RefillCard(refillIso: c.refillIso, onPick: c.setRefill),
            const SizedBox(height: Spacing.md),
            WindDownCard(done: c.windDownDone, onToggle: c.toggleWindDown),
            const SizedBox(height: Spacing.md),
            Text('Not medical advice. For support only.', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
