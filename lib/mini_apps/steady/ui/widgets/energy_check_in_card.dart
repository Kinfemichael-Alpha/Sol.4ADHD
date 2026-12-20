import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class EnergyCheckInCard extends StatelessWidget {
  const EnergyCheckInCard({
    super.key,
    required this.level,
    required this.line,
    required this.onCheckIn,
  });

  final int? level;
  final String line;
  final ValueChanged<int> onCheckIn;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('How is your energy?', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(line, style: text.bodyMedium),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            for (final option in const [1, 2, 3]) ...[
              OutlinedButton(
                onPressed: () => onCheckIn(option),
                child: Text(_label(option)),
              ),
              if (option != 3) const SizedBox(width: Spacing.sm),
            ],
          ]),
        ]),
      ),
    );
  }

  String _label(int level) => switch (level) {
        1 => '1 Low',
        2 => '2 Okay',
        _ => '3 Good',
      };
}
