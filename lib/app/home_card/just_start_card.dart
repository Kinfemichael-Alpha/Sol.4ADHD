import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../core/widgets/surface_card.dart';
import 'just_start_page.dart';

/// Home card: start anything for just 2 minutes. Stopping is always fine.
class JustStartCard extends StatelessWidget {
  const JustStartCard({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Hard to begin?', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          const Text('Try just 2 minutes. You can stop after that.'),
          const SizedBox(height: Spacing.sm),
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const JustStartPage()),
            ),
            child: const Text('Just start'),
          ),
        ],
      ),
    );
  }
}
