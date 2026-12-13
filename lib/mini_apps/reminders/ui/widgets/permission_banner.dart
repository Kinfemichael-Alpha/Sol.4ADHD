import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class PermissionBanner extends StatelessWidget {
  const PermissionBanner({super.key, required this.onAllow});

  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Allow notifications', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text('Reminders need notifications and exact timing to arrive on time.', style: text.bodyMedium),
          TextButton(onPressed: onAllow, child: const Text('Allow')),
        ],
      ),
    );
  }
}
