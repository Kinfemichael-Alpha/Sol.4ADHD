import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/body_double_controller.dart';
import 'partner_avatar.dart';

class BodyDoubleFinishedView extends StatelessWidget {
  const BodyDoubleFinishedView({super.key, required this.controller});

  final BodyDoubleController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const PartnerAvatar(size: 100),
          const SizedBox(height: Spacing.lg),
          Text('Session complete!', style: text.headlineMedium),
          const SizedBox(height: Spacing.sm),
          Text(
            'You worked on "${c.task}" for ${c.elapsedDisplay}.',
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.xl),
          FilledButton(
            onPressed: c.reset,
            style: FilledButton.styleFrom(
              backgroundColor: SolnestColors.nest,
              foregroundColor: Colors.white,
            ),
            child: const Text('Start another'),
          ),
        ],
      ),
    );
  }
}
