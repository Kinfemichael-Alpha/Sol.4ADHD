import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class BillsEmptyView extends StatelessWidget {
  const BillsEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 72,
              color: SolnestColors.muted.withOpacity(0.4),
            ),
            const SizedBox(height: Spacing.lg),
            Text('No bills yet.', style: text.titleMedium),
            const SizedBox(height: Spacing.sm),
            Text(
              'Add your recurring bills so you never forget a payment.',
              style: text.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
