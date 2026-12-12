import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';

class TodayIntroCard extends StatelessWidget {
  const TodayIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(Spacing.lg),
      decoration: BoxDecoration(
        color: adaptiveTint(context, SolnestColors.tintSun),
        borderRadius: BorderRadius.circular(Spacing.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Why only 3?', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(
            'ADHD brains see everything as urgent. Picking just 3 things removes the noise and makes starting easier.',
            style: text.bodyMedium,
          ),
        ],
      ),
    );
  }
}
