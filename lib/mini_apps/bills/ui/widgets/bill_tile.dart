import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/bill.dart';

class BillTile extends StatelessWidget {
  const BillTile({
    super.key,
    required this.bill,
    required this.onPaid,
    required this.onDelete,
  });

  final Bill bill;
  final VoidCallback onPaid;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.sm),
      child: Material(
        color: bill.paidThisMonth
            ? colorScheme.surfaceVariant.withOpacity(0.5)
            : colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Spacing.radius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.lg,
            vertical: Spacing.md,
          ),
          child: Row(
            children: [
              InkWell(
                onTap: onPaid,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.xs),
                  child: Icon(
                    bill.paidThisMonth
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: bill.paidThisMonth
                        ? colorScheme.primary
                        : colorScheme.outline,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bill.name,
                      style: text.bodyLarge?.copyWith(
                        decoration: bill.paidThisMonth
                            ? TextDecoration.lineThrough
                            : null,
                        color: bill.paidThisMonth ? colorScheme.outline : null,
                      ),
                    ),
                    if (bill.notes.isNotEmpty)
                      Text(
                        bill.notes,
                        style: text.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    Text(
                      'Due day ${bill.dueDay}${bill.isRecurring ? ' · monthly' : ''}',
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${bill.amount.toStringAsFixed(2)}',
                    style: text.titleMedium?.copyWith(
                      color: bill.paidThisMonth ? colorScheme.outline : null,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    tooltip: 'Delete',
                    onPressed: onDelete,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
