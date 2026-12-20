import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/bills/data/bill.dart';
import 'package:solnest/mini_apps/bills/data/bill_repository.dart';
import 'package:solnest/mini_apps/bills/logic/bill_status.dart';
import 'package:solnest/mini_apps/bills/logic/bills_controller.dart';
import 'package:solnest/mini_apps/bills/ui/screens/bills_screen.dart';

void main() {
  final now = DateTime(2026, 12, 20, 10);
  Bill bill(DateTime due, {bool paid = false}) =>
      Bill(id: 1, name: 'Rent', due: due, paid: paid);

  test('status lines are calm', () {
    expect(billStatus(bill(now), now), 'Due today');
    expect(billStatus(bill(DateTime(2026, 12, 21)), now), 'Due tomorrow');
    expect(billStatus(bill(DateTime(2026, 12, 25)), now), 'Due in 5 days');
    expect(billStatus(bill(DateTime(2026, 12, 19)), now), 'Was due yesterday. Paying today is fine.');
    expect(billStatus(bill(DateTime(2026, 12, 17)), now), 'Was due 3 days ago. Paying today is fine.');
    expect(billStatus(bill(now, paid: true), now), 'Paid');
  });

  test('next month keeps the day or the last day of a short month', () {
    expect(nextMonth(DateTime(2026, 12, 15)), DateTime(2027, 1, 15));
    expect(nextMonth(DateTime(2026, 1, 31)), DateTime(2026, 2, 28));
    expect(nextMonth(DateTime(2028, 1, 31)), DateTime(2028, 2, 29));
  });

  test('bill survives encode and decode', () {
    final b = Bill(id: 2, name: 'Phone', due: now, note: '\$20', monthly: true);
    final back = Bill.decode(b.encode())!;
    expect([back.id, back.name, back.due, back.note, back.monthly], [2, 'Phone', now, '\$20', true]);
  });

  test('one-time bill becomes paid; monthly rolls forward; list sorts', () async {
    final c = BillsController(BillRepository(MemoryStore()));
    await c.add('Later', DateTime(2027, 1, 5));
    await c.add('Soon', DateTime(2026, 12, 22));
    await c.add('Rent', DateTime(2026, 12, 25), monthly: true);
    expect(c.bills.map((b) => b.name), ['Soon', 'Rent', 'Later']);
    await c.markPaid(2);
    expect(c.bills.last.name, 'Soon');
    expect(c.bills.last.paid, isTrue);
    await c.markPaid(3);
    final rent = c.bills.firstWhere((b) => b.name == 'Rent');
    expect(rent.paid, isFalse);
    expect(rent.due, DateTime(2027, 1, 25));
  });

  test('blank names are ignored', () async {
    final c = BillsController(BillRepository(MemoryStore()));
    await c.add('  ', now);
    expect(c.bills, isEmpty);
  });

  testWidgets('shows an empty state and a saved bill', (tester) async {
    final store = MemoryStore();
    await BillRepository(store).save([Bill(id: 1, name: 'Water', due: DateTime(2026, 12, 22))]);
    await tester.pumpWidget(MaterialApp(home: BillsScreen(store: store, clock: () => now)));
    await tester.pumpAndSettle();
    expect(find.text('Water'), findsOneWidget);
    expect(find.text('Due in 2 days'), findsOneWidget);
  });
}
