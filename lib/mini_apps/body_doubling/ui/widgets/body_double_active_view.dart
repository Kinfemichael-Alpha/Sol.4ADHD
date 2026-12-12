import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';
import '../../logic/body_double_controller.dart';
import 'partner_avatar.dart';

class BodyDoubleActiveView extends StatelessWidget {
  const BodyDoubleActiveView({super.key, required this.controller});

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
          Text(
            c.partnerMessage,
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.md),
          Text(c.task, style: text.titleMedium, textAlign: TextAlign.center),
          const SizedBox(height: Spacing.xl),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.xl,
              vertical: Spacing.lg,
            ),
            decoration: BoxDecoration(
              color: adaptiveTint(context, SolnestColors.mist),
              borderRadius: BorderRadius.circular(Spacing.radius),
            ),
            child: Text(
              c.timeDisplay,
              style: text.displayMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: Spacing.xl),
          FilledButton.icon(
            onPressed: c.finishEarly,
            icon: const Icon(Icons.flag),
            label: const Text('Finish'),
            style: FilledButton.styleFrom(
              backgroundColor: SolnestColors.sun,
              foregroundColor: SolnestColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
