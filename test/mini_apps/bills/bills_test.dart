import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/bills/data/bill.dart';
import 'package:solnest/mini_apps/bills/data/bill_repository.dart';
import 'package:solnest/mini_apps/bills/logic/bills_controller.dart';

void main() {
  var now = DateTime(2026, 12, 11, 10, 0);

  BillsController make(MemoryStore store) =>
      BillsController(BillRepository(store), clock: () => now);

  setUp(() => now = DateTime(2026, 12, 11, 10, 0));

  test('adds a bill and persists it', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.addBill(name: ' Electricity ', amount: 42.5, dueDay: 20);

    final bill = c.bills.single;
    expect(bill.name, 'Electricity');
    expect(bill.amount, 42.5);
    expect(bill.dueDay, 20);

    final reloaded = make(store);
    await reloaded.load();
    expect(reloaded.bills.single.name, 'Electricity');
  });

  test('totals include paid and unpaid bills', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Rent', amount: 900, dueDay: 1);
    await c.addBill(name: 'Internet', amount: 50, dueDay: 15);
    expect(c.totalMonthlyAmount, 950);
    expect(c.unpaidAmount, 950);

    await c.markPaid(c.bills.first);
    expect(c.totalMonthlyAmount, 950);
    expect(c.unpaidAmount, 50);
    expect(c.paidBills, hasLength(1));
  });

  test('markPaid and markUnpaid update the bill', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Phone', amount: 30, dueDay: 12);
    await c.markPaid(c.bills.single);
    expect(c.bills.single.paidThisMonth, isTrue);
    expect(c.bills.single.lastPaidAt, now);

    await c.markUnpaid(c.bills.single);
    expect(c.bills.single.paidThisMonth, isFalse);
  });

  test('classifies overdue and due soon bills', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Overdue', amount: 10, dueDay: 5);
    await c.addBill(name: 'Soon', amount: 20, dueDay: 13);
    await c.addBill(name: 'Later', amount: 30, dueDay: 25);

    expect(c.overdueBills.map((b) => b.name), ['Overdue']);
    expect(c.dueSoonBills.map((b) => b.name), ['Soon']);
  });

  test('paid bills are no longer overdue', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Overdue', amount: 10, dueDay: 5);
    await c.markPaid(c.bills.single);

    expect(c.overdueBills, isEmpty);
    expect(c.dueSoonBills, isEmpty);
  });

  test('resets monthly bills when a new month starts', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.addBill(name: 'Rent', amount: 100, dueDay: 5);
    await c.markPaid(c.bills.single);
    expect(c.paidBills, hasLength(1));

    now = DateTime(2027, 1, 2);
    await c.load();
    expect(c.unpaidBills, hasLength(1));
    expect(c.paidBills, isEmpty);
  });

  test('non-recurring paid bills stay paid after a month change', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.addBill(
      name: 'One-off fee',
      amount: 15,
      dueDay: 5,
      isRecurring: false,
    );
    await c.markPaid(c.bills.single);

    now = DateTime(2027, 2, 10);
    await c.load();
    expect(c.bills.single.paidThisMonth, isTrue);
  });

  test('an unpaid past-due bill is overdue but not due soon', () async {
    now = DateTime(2027, 1, 31, 9);
    final c = make(MemoryStore());
    await c.addBill(name: 'Rent', amount: 100, dueDay: 1);

    expect(c.overdueBills.map((b) => b.name), ['Rent']);
    expect(c.dueSoonBills, isEmpty);
  });

  test('other unpaid excludes overdue and due soon bills', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Overdue', amount: 10, dueDay: 5);
    await c.addBill(name: 'Soon', amount: 20, dueDay: 13);
    await c.addBill(name: 'Later', amount: 30, dueDay: 25);

    expect(c.otherUnpaidBills.map((b) => b.name), ['Later']);
  });

  test('due day clamps to short months', () {
    const bill = Bill(id: 1, name: 'Rent', amount: 1, dueDay: 31);
    expect(bill.dueDateInMonth(DateTime(2027, 2, 1)), DateTime(2027, 2, 28));
    expect(bill.nextDueDate(DateTime(2027, 3, 1)), DateTime(2027, 3, 31));
    expect(bill.nextDueDate(DateTime(2027, 4, 1)), DateTime(2027, 4, 30));
  });

  test('rejects empty, zero, negative and invalid bills', () async {
    final c = make(MemoryStore());
    expect(await c.addBill(name: '', amount: 5, dueDay: 5), isFalse);
    expect(await c.addBill(name: 'Zero', amount: 0, dueDay: 5), isFalse);
    expect(await c.addBill(name: 'Negative', amount: -1, dueDay: 5), isFalse);
    expect(await c.addBill(name: 'Bad day', amount: 5, dueDay: 32), isFalse);
    expect(c.bills, isEmpty);
  });

  test('deletes a bill', () async {
    final c = make(MemoryStore());
    await c.addBill(name: 'Trash', amount: 5, dueDay: 8);
    await c.deleteBill(c.bills.single.id);
    expect(c.bills, isEmpty);
  });

  test('bill json round trip', () {
    const bill = Bill(
      id: 7,
      name: 'Internet',
      amount: 45.5,
      dueDay: 12,
      notes: 'fiber',
      isRecurring: false,
    );
    final decoded = Bill.decode(bill.encode())!;
    expect(decoded.id, 7);
    expect(decoded.name, 'Internet');
    expect(decoded.amount, 45.5);
    expect(decoded.dueDay, 12);
    expect(decoded.notes, 'fiber');
    expect(decoded.isRecurring, isFalse);
  });

  test('bill decode rejects invalid data', () {
    expect(Bill.decode('not json'), isNull);
    expect(
      Bill.decode('{"id":1,"name":"","amount":1,"dueDay":5}'),
      isNull,
    );
    expect(
      Bill.decode('{"id":1,"name":"x","amount":1,"dueDay":99}'),
      isNull,
    );
  });
}
