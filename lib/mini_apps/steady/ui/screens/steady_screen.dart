import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/steady_repository.dart';
import '../../logic/steady_controller.dart';
import '../widgets/energy_check_in_card.dart';
import '../widgets/reset_timer_card.dart';
import '../widgets/shrunk_plan_card.dart';
import '../widgets/support_note.dart';

class SteadyScreen extends StatefulWidget {
  const SteadyScreen({super.key});

  @override
  State<SteadyScreen> createState() => _SteadyScreenState();
}

class _SteadyScreenState extends State<SteadyScreen> {
  SteadyController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    _controller = SteadyController(SteadyRepository(AppScope.of(context).store));
    _controller!.load();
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
        title: Text('Steady', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Low day? The plan gets smaller. Nothing is broken.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            EnergyCheckInCard(
              level: c.todayCheckIn?.level,
              line: c.compassion,
              onCheckIn: c.checkIn,
            ),
            const SizedBox(height: Spacing.md),
            ShrunkPlanCard(
              mode: c.mode,
              actions: c.visibleActions,
              slots: c.remainingSlots,
              onAdd: c.addAction,
              onToggle: c.toggleAction,
            ),
            const SizedBox(height: Spacing.md),
            const ResetTimerCard(),
            const SizedBox(height: Spacing.md),
            const SupportNote(),
            const SizedBox(height: Spacing.md),
            Text('Not medical advice or treatment.', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
