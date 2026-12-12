import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';

class AllPaidBanner extends StatelessWidget {
  const AllPaidBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(Spacing.lg),
      decoration: BoxDecoration(
        color: adaptiveTint(context, SolnestColors.tintMint),
        borderRadius: BorderRadius.circular(Spacing.radius),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: Spacing.sm),
          Expanded(child: Text('All paid up!', style: text.titleMedium)),
        ],
      ),
    );
  }
}
