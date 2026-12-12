import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/bill.dart';
import '../../data/bill_repository.dart';
import '../../logic/bills_controller.dart';
import '../widgets/bill_tile.dart';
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
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Bills', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.bills.isEmpty) {
            return _buildEmpty(context, text);
          }
          return _buildList(context, c, text);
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

  Widget _buildEmpty(BuildContext context, TextTheme text) {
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

  Widget _buildList(BuildContext context, BillsController c, TextTheme text) {
    final overdue = c.overdueBills;
    final dueSoon = c.dueSoonBills;
    final upcoming = c.bills.where((b) => !b.paidThisMonth && !b.isOverdue(c.load as DateTime Function()?) && !b.isDueSoon(c.load as DateTime Function()?) as bool).toList();
    final paid = c.paidBills;

    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        if (overdue.isNotEmpty) ...[
          _buildSectionHeader(context, 'Overdue', Colors.red, overdue.length),
          for (final bill in overdue)
            BillTile(
              bill: bill,
              onPaid: () => c.markPaid(bill),
              onDelete: () => c.deleteBill(bill.id),
            ),
          const SizedBox(height: Spacing.lg),
        ],
        if (dueSoon.isNotEmpty) ...[
          _buildSectionHeader(context, 'Due soon', Colors.orange, dueSoon.length),
          for (final bill in dueSoon)
            BillTile(
              bill: bill,
              onPaid: () => c.markPaid(bill),
              onDelete: () => c.deleteBill(bill.id),
            ),
          const SizedBox(height: Spacing.lg),
        ],
        if (c.unpaidBills.isNotEmpty) ...[
          Text('Unpaid', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          for (final bill in c.unpaidBills)
            BillTile(
              bill: bill,
              onPaid: () => c.markPaid(bill),
              onDelete: () => c.deleteBill(bill.id),
            ),
        ] else if (overdue.isEmpty && dueSoon.isEmpty) ...[
          Container(
            padding: const EdgeInsets.all(Spacing.lg),
            decoration: BoxDecoration(
              color: SolnestColors.tintMint,
              borderRadius: BorderRadius.circular(Spacing.radius),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: Spacing.sm),
                Expanded(
                  child: Text('All paid up!', style: text.titleMedium),
                ),
              ],
            ),
          ),
        ],
        if (paid.isNotEmpty) ...[
          const SizedBox(height: Spacing.lg),
          Text('Paid this month', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          for (final bill in paid)
            BillTile(
              bill: bill,
              onPaid: () => c.markUnpaid(bill),
              onDelete: () => c.deleteBill(bill.id),
            ),
        ],
        const SizedBox(height: Spacing.xl),
        Container(
          padding: const EdgeInsets.all(Spacing.lg),
          decoration: BoxDecoration(
            color: SolnestColors.mist,
            borderRadius: BorderRadius.circular(Spacing.radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Monthly total', style: text.titleMedium),
              const SizedBox(height: Spacing.xs),
              Text(
                '\$${c.totalMonthlyAmount.toStringAsFixed(2)}',
                style: text.headlineMedium?.copyWith(
                  color: SolnestColors.nest,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (c.unpaidAmount > 0) ...[
                const SizedBox(height: Spacing.xs),
                Text(
                  '\$${c.unpaidAmount.toStringAsFixed(2)} remaining',
                  style: text.bodyMedium,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String label, Color color, int count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.sm),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.sm, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$label ($count)',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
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
