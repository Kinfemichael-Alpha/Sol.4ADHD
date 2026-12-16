import 'package:material_ui/material_ui.dart';

import '../../logic/just_start_timer.dart';

class JustStartTimerControls extends StatelessWidget {
  const JustStartTimerControls({
    super.key,
    required this.phase,
    required this.onStart,
    required this.onStop,
    required this.onKeepGoing,
    required this.onBack,
  });

  final JustStartPhase phase;
  final VoidCallback onStart;
  final VoidCallback onStop;
  final VoidCallback onKeepGoing;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    switch (phase) {
      case JustStartPhase.idle:
        return FilledButton(
          onPressed: onStart,
          child: const Text('Start 2 minutes'),
        );
      case JustStartPhase.running:
        return Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onStop,
                child: const Text("I'm done"),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: onStop,
                child: const Text('Stop for now'),
              ),
            ),
          ],
        );
      case JustStartPhase.complete:
        return Column(
          children: [
            const Text(
              'That was 2 minutes. Keep going or stop?',
              textAlign: TextAlign.center,
            ),
            FilledButton(onPressed: onKeepGoing, child: const Text('Keep going')),
            OutlinedButton(onPressed: onStop, child: const Text('Stop')),
          ],
        );
      case JustStartPhase.stopped:
        return Column(
          children: [
            const Text('You can stop here. Nice work getting started.'),
            TextButton(onPressed: onBack, child: const Text('Back to Move')),
          ],
        );
    }
  }
}
