import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/bill.dart';
import '../../logic/bills_controller.dart';
import 'all_paid_banner.dart';
import 'bill_tile.dart';
import 'bills_section_header.dart';
import 'bills_summary_card.dart';

class BillsList extends StatelessWidget {
  const BillsList({super.key, required this.controller});

  final BillsController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final text = Theme.of(context).textTheme;
    final overdue = c.overdueBills;
    final dueSoon = c.dueSoonBills;
    final otherUnpaid = c.otherUnpaidBills;

    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        if (overdue.isNotEmpty) ...[
          BillsSectionHeader(label: 'Overdue', color: Colors.red, count: overdue.length),
          for (final bill in overdue) _tile(c, bill),
          const SizedBox(height: Spacing.lg),
        ],
        if (dueSoon.isNotEmpty) ...[
          BillsSectionHeader(label: 'Due soon', color: Colors.orange, count: dueSoon.length),
          for (final bill in dueSoon) _tile(c, bill),
          const SizedBox(height: Spacing.lg),
        ],
        if (otherUnpaid.isNotEmpty) ...[
          Text('Unpaid', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          for (final bill in otherUnpaid) _tile(c, bill),
        ] else if (c.unpaidBills.isEmpty) ...[
          const AllPaidBanner(),
        ],
        if (c.paidBills.isNotEmpty) ...[
          const SizedBox(height: Spacing.lg),
          Text('Paid this month', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          for (final bill in c.paidBills) _tile(c, bill, paid: true),
        ],
        const SizedBox(height: Spacing.xl),
        BillsSummaryCard(controller: c),
      ],
    );
  }

  Widget _tile(BillsController c, Bill bill, {bool paid = false}) => BillTile(
        bill: bill,
        onPaid: () => paid ? c.markUnpaid(bill) : c.markPaid(bill),
        onDelete: () => c.deleteBill(bill.id),
      );
}


