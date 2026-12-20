import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/bills_repository.dart';
import '../../logic/bills_controller.dart';
import '../widgets/add_bill_dialog.dart';
import '../widgets/bill_tile.dart';
import '../widgets/proof_note_dialog.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  BillsController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = AppScope.of(context).store;
    _controller = BillsController(BillsRepository(store))..load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final result = await showAddBillDialog(context);
    if (result == null) return;
    await _controller!.add(
      name: result.name,
      due: result.due,
      amount: result.amount,
    );
  }

  Future<void> _proof(String id, String? initial) async {
    final note = await showProofNoteDialog(context, initial);
    if (note != null) await _controller!.setProof(id, note);
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Bills', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('New bill'),
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('See what is due before it is overdue.', style: text.bodyLarge),
            Text('${c.openCount} open', style: text.bodySmall),
            const SizedBox(height: Spacing.md),
            if (c.items.isEmpty)
              Text('No bills yet. Add one guardrail.', style: text.bodyMedium),
            for (final bill in c.items) ...[
              BillTile(
                bill: bill,
                state: c.state(bill),
                days: c.days(bill),
                onTogglePaid: () => c.togglePaid(bill.id),
                onProof: (initial) => _proof(bill.id, initial),
                onDelete: () => c.remove(bill.id),
              ),
              const SizedBox(height: Spacing.sm),
            ],
          ],
        ),
      ),
    );
  }
}
