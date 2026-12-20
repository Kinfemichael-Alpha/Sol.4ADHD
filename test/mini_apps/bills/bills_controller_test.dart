import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/bills/data/bills_repository.dart';
import 'package:solnest/mini_apps/bills/logic/bill_rules.dart';
import 'package:solnest/mini_apps/bills/logic/bills_controller.dart';

void main() {
  final now = DateTime(2026, 12, 20, 9);

  test('adds and sorts bills by date, open first', () async {
    final repo = BillsRepository(MemoryStore());
    final c = BillsController(repo, clock: () => now);
    await c.add(name: 'Rent', due: now.add(const Duration(days: 5)));
    await c.add(name: 'Internet', due: now.add(const Duration(days: 1)));
    expect(c.items.map((b) => b.name), ['Internet', 'Rent']);
    expect(c.openCount, 2);
  });

  test('states reflect due window', () async {
    final repo = BillsRepository(MemoryStore());
    final c = BillsController(repo, clock: () => now);
    await c.add(name: 'Today', due: now);
    await c.add(name: 'Soon', due: now.add(const Duration(days: 2)));
    await c.add(name: 'Later', due: now.add(const Duration(days: 10)));
    expect(c.state(c.items[0]), BillState.dueToday);
    expect(c.state(c.items[1]), BillState.dueSoon);
    expect(c.state(c.items[2]), BillState.later);
  });

  test('mark paid and proof note persist', () async {
    final store = MemoryStore();
    final repo = BillsRepository(store);
    final c = BillsController(repo, clock: () => now);
    await c.add(name: 'Power', due: now.add(const Duration(days: 3)));
    final id = c.items.single.id;
    await c.togglePaid(id);
    await c.setProof(id, 'Receipt in drawer');
    final reload = BillsController(repo, clock: () => now);
    await reload.load();
    expect(reload.items.single.paid, isTrue);
    expect(reload.items.single.proofNote, 'Receipt in drawer');
    expect(reload.openCount, 0);
  });

  test('overdue has negative days and paid goes last', () async {
    final repo = BillsRepository(MemoryStore());
    final c = BillsController(repo, clock: () => now);
    await c.add(name: 'Old', due: now.subtract(const Duration(days: 2)));
    await c.add(name: 'New', due: now.add(const Duration(days: 2)));
    final old = c.items.firstWhere((b) => b.name == 'Old');
    await c.togglePaid(old.id);
    expect(c.days(old), -2);
    expect(c.items.last.name, 'Old');
  });
}
