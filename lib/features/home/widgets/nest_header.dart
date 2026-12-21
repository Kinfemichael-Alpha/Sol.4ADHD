import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/solnest_logo.dart';
import '../../guide/guide_screen.dart';

class NestHeader extends StatelessWidget {
  const NestHeader({super.key, required this.onOpenSettings, required this.onOpenReview});

  final VoidCallback onOpenSettings;
  final VoidCallback onOpenReview;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Your nest', style: Theme.of(context).textTheme.headlineMedium),
        Row(
          children: [
            IconButton(
              tooltip: 'Weekly review',
              onPressed: onOpenReview,
              icon: const Icon(Icons.insights_outlined),
            ),
            IconButton(
              tooltip: 'User guide',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const GuideScreen()),
              ),
              icon: const Icon(Icons.help_outline),
            ),
            IconButton(
              tooltip: 'Settings',
              onPressed: onOpenSettings,
              icon: const Icon(Icons.settings_outlined),
            ),
            const SolnestLogo(),
          ],
        ),
      ],
    );
  }
}
