import 'package:material_ui/material_ui.dart';

import '../../../core/theme/spacing.dart';

class EmptyNest extends StatelessWidget {
  const EmptyNest({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.xl),
      child: Column(
        children: [
          Text('Your nest is empty', style: text.titleLarge),
          const SizedBox(height: Spacing.sm),
          Text(
            'Add the first tool that would help.',
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
