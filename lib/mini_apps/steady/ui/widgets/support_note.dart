import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class SupportNote extends StatelessWidget {
  const SupportNote({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('If you feel unsafe', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(
            'Contact local emergency services or someone you trust. '
            'This app is not treatment, diagnosis, or a crisis service.',
            style: text.bodySmall,
          ),
        ]),
      ),
    );
  }
}
