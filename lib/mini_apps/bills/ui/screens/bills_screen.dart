import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../data/bill_repository.dart';
import '../../logic/bills_controller.dart';
import '../widgets/bills_empty_view.dart';
import '../widgets/bills_list.dart';
import 'add_bill_sheet.dart';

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
    final c = BillsController(BillRepository(store), clock: widget.clock);
    _controller = c;
    c.load();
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

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text('Bills', style: Theme.of(context).textTheme.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.bills.isEmpty) return const BillsEmptyView();
          return BillsList(controller: c);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddBill(context),
        icon: const Icon(Icons.add),
        label: const Text('Add bill'),
        backgroundColor: SolnestColors.sun,
        foregroundColor: SolnestColors.ink,
      ),
    );
  }

  void _showAddBill(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => AddBillSheet(
        onAdd: (name, amount, dueDay, notes, recurring) {
          _controller!.addBill(
            name: name,
            amount: amount,
            dueDay: dueDay,
            notes: notes,
            isRecurring: recurring,
          );
        },
      ),
    );
  }
}
