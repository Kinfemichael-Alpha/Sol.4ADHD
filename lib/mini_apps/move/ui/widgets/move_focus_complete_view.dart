import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';

class MoveFocusCompleteView extends StatelessWidget {
  const MoveFocusCompleteView({
    super.key,
    required this.onDone,
    required this.onAnotherRound,
  });

  final VoidCallback onDone;
  final VoidCallback onAnotherRound;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Time is up.'),
            const SizedBox(height: Spacing.lg),
            FilledButton(onPressed: onDone, child: const Text('Done')),
            OutlinedButton(
              onPressed: onAnotherRound,
              child: const Text('Another round'),
            ),
          ],
        ),
      ),
    );
  }
}
