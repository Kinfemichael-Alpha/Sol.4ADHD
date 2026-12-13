import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';

class SettingsAboutSection extends StatelessWidget {
  const SettingsAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Text(
          'Solnest is built for ADHD brains. Everything stays on your device — '
          'no accounts, ads, analytics, or network calls.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: Spacing.sm),
        Text('Version 0.1.0', style: text.bodyMedium),
      ],
    );
  }
}
