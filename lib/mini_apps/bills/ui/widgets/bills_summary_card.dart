import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';
import '../../logic/bills_controller.dart';

class BillsSummaryCard extends StatelessWidget {
  const BillsSummaryCard({super.key, required this.controller});

  final BillsController controller;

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
          Text('Monthly total', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(
            '\$${controller.totalMonthlyAmount.toStringAsFixed(2)}',
            style: text.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (controller.unpaidAmount > 0) ...[
            const SizedBox(height: Spacing.xs),
            Text(
              '\$${controller.unpaidAmount.toStringAsFixed(2)} remaining',
              style: text.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
