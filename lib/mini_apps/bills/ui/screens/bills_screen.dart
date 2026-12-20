import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/bill.dart';
import '../../data/bill_repository.dart';
import '../../logic/bills_controller.dart';
import '../widgets/add_bill_sheet.dart';
import '../widgets/bill_tile.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> with WidgetsBindingObserver {
  BillsController? _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    _controller = BillsController(BillRepository(store))..load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _controller?.load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final bill = await showAddBillSheet(context);
    if (bill != null) await _controller!.add(bill.name, bill.due, note: bill.note, monthly: bill.monthly);
  }

  void _remind(Bill bill) => AppScope.of(context)
    ..inbox.send(MiniAppHandoff(fromId: 'bills', toId: 'reminders', payload: 'Pay ${bill.name}'))
    ..openMiniApp(context, 'reminders');

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final now = (widget.clock ?? DateTime.now)();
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
        label: const Text('Add bill'),
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Write it down once. Check it off when paid.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            if (c.bills.isEmpty) const Text('No bills yet.'),
            for (final b in c.bills)
              BillTile(
                bill: b,
                now: now,
                onPaid: () => c.markPaid(b.id),
                onRemind: () => _remind(b),
                onDelete: () => c.delete(b.id),
              ),
          ],
        ),
      ),
    );
  }
}
