import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class RefillCard extends StatelessWidget {
  const RefillCard({super.key, required this.refillIso, required this.onPick});

  final String? refillIso;
  final ValueChanged<DateTime?> onPick;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final date = refillIso == null ? null : DateTime.tryParse(refillIso!);
    final label = date == null
        ? 'No refill date set'
        : 'Refill: ${date.year}-${_2(date.month)}-${_2(date.day)}';
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Meds refill', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(label, style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            FilledButton.tonal(
              onPressed: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 3),
                  initialDate: date ?? now,
                );
                if (picked != null) onPick(picked);
              },
              child: const Text('Set date'),
            ),
            const SizedBox(width: Spacing.sm),
            if (date != null)
              TextButton(onPressed: () => onPick(null), child: const Text('Clear')),
          ]),
        ]),
      ),
    );
  }

  String _2(int n) => n.toString().padLeft(2, '0');
}
