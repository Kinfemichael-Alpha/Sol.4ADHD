import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/action_check.dart';

class ChecksCard extends StatelessWidget {
  const ChecksCard({super.key, required this.checks, required this.onToggle});

  final List<ActionCheck> checks;
  final ValueChanged<String> onToggle;

  String _when(DateTime at) {
    final local = at.toLocal();
    final m = local.minute.toString().padLeft(2, '0');
    return '${local.hour}:$m';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Did I do it?', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text('One tap to confirm. Stays on this phone.', style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          for (final check in checks)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: check.done,
              onChanged: (_) => onToggle(check.id),
              title: Text(check.label),
              subtitle: check.lastCheckedAt == null
                  ? null
                  : Text('Confirmed ${_when(check.lastCheckedAt!)}'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
        ]),
      ),
    );
  }
}
