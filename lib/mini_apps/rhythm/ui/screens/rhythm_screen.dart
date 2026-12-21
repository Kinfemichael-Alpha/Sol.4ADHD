import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/rhythm_repository.dart';
import '../../logic/rhythm_controller.dart';
import '../../logic/rhythm_stats.dart';
import '../widgets/observation_form.dart';
import '../widgets/suggestion_card.dart';

class RhythmScreen extends StatefulWidget {
  const RhythmScreen({super.key});

  @override
  State<RhythmScreen> createState() => _RhythmScreenState();
}

class _RhythmScreenState extends State<RhythmScreen> {
  RhythmController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    _controller = RhythmController(RhythmRepository(AppScope.of(context).store));
    _controller!.load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _useSuggestion(TaskStats stats) {
    final scope = AppScope.of(context);
    scope.inbox.send(MiniAppHandoff(
      fromId: 'rhythm',
      toId: 'reminders',
      payload: stats.handoffText,
    ));
    scope.openMiniApp(context, 'reminders');
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Rhythm', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Log what actually happened. Suggestions are computed here, on your phone.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            ObservationForm(onAdd: c.add),
            const SizedBox(height: Spacing.md),
            if (c.stats.isEmpty)
              Text('Add one observation to see your first suggestion.', style: text.bodyMedium),
            for (final stats in c.stats) ...[
              SuggestionCard(stats: stats, onUse: () => _useSuggestion(stats)),
              const SizedBox(height: Spacing.sm),
            ],
            const SizedBox(height: Spacing.md),
            Text('No account. No server. Nothing leaves this device.', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
