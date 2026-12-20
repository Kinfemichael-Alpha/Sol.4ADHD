import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/bill.dart';
import '../../logic/bill_rules.dart';

class BillTile extends StatelessWidget {
  const BillTile({
    super.key,
    required this.bill,
    required this.state,
    required this.days,
    required this.onTogglePaid,
    required this.onProof,
    required this.onDelete,
  });

  final Bill bill;
  final BillState state;
  final int days;
  final VoidCallback onTogglePaid;
  final ValueChanged<String?> onProof;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: ListTile(
        title: Text(bill.name),
        subtitle: Text(_subtitle()),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'paid') onTogglePaid();
            if (value == 'proof') onProof(bill.proofNote);
            if (value == 'delete') onDelete();
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'paid', child: Text(bill.paid ? 'Mark unpaid' : 'Mark paid')),
            const PopupMenuItem(value: 'proof', child: Text('Proof note')),
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }

  String _subtitle() {
    final when = days == 0 ? 'today' : days > 0 ? 'in $days days' : '${-days} days late';
    final amount = bill.amount == null || bill.amount!.isEmpty ? '' : ' · ${bill.amount}';
    final proof = bill.proofNote == null || bill.proofNote!.isEmpty ? '' : ' · proof noted';
    return '${state.label} · $when$amount$proof';
  }
}

const billTileGap = SizedBox(height: Spacing.sm);
