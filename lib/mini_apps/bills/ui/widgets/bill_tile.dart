import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/bill.dart';
import '../../logic/bill_status.dart';

class BillTile extends StatelessWidget {
  const BillTile({
    super.key,
    required this.bill,
    required this.now,
    required this.onPaid,
    required this.onRemind,
    required this.onDelete,
  });

  final Bill bill;
  final DateTime now;
  final VoidCallback onPaid;
  final VoidCallback onRemind;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final detail = [billStatus(bill, now), if (bill.note.isNotEmpty) bill.note].join(' · ');
    return Card(
      child: ListTile(
        minVerticalPadding: Spacing.md,
        title: Text(bill.name),
        subtitle: Text(detail),
        trailing: PopupMenuButton<String>(
          tooltip: 'Bill options',
          onSelected: (v) => v == 'paid' ? onPaid() : v == 'remind' ? onRemind() : onDelete(),
          itemBuilder: (_) => [
            if (!bill.paid) const PopupMenuItem(value: 'paid', child: Text('Mark paid')),
            if (!bill.paid) const PopupMenuItem(value: 'remind', child: Text('Remind me')),
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}
