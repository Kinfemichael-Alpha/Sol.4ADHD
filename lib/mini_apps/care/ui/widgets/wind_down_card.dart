import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../logic/wind_down_steps.dart';

class WindDownCard extends StatelessWidget {
  const WindDownCard({super.key, required this.done, required this.onToggle});

  final List<String> done;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Wind down', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          for (final step in windDownSteps)
            CheckboxListTile(
              dense: true,
              value: done.contains(step),
              title: Text(step),
              onChanged: (_) => onToggle(step),
            ),
        ]),
      ),
    );
  }
}
