import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';

class PatternNotice extends StatelessWidget {
  const PatternNotice({super.key, required this.feeling});

  final String feeling;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(Spacing.lg),
      decoration: BoxDecoration(
        color: adaptiveTint(context, SolnestColors.mist),
        borderRadius: BorderRadius.circular(Spacing.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pattern noticed', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(
            'You often feel ${feeling.toLowerCase()}. That\'s okay. Awareness is the first step.',
            style: text.bodyMedium,
          ),
        ],
      ),
    );
  }
}
