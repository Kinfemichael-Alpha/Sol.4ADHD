import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../logic/reset_timer_controller.dart';

class ResetTimerCard extends StatefulWidget {
  const ResetTimerCard({super.key});

  @override
  State<ResetTimerCard> createState() => _ResetTimerCardState();
}

class _ResetTimerCardState extends State<ResetTimerCard> {
  final _timer = ResetTimerController();

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('60-second reset', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          ListenableBuilder(
            listenable: _timer,
            builder: (context, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_timer.clock, style: text.displaySmall),
                Text(_timer.cue, style: text.bodyMedium),
                const SizedBox(height: Spacing.sm),
                Row(children: [
                  FilledButton(
                    onPressed: _timer.running ? _timer.pause : _timer.start,
                    child: Text(_timer.running ? 'Pause' : 'Start'),
                  ),
                  const SizedBox(width: Spacing.sm),
                  OutlinedButton(onPressed: _timer.reset, child: const Text('Reset')),
                ]),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
