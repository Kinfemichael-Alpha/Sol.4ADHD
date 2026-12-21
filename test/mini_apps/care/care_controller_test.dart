import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/care/logic/care_controller.dart';
import 'package:solnest/mini_apps/care/data/care_repository.dart';
import 'package:solnest/mini_apps/care/data/care_models.dart';


void main() {
  test('markDone logs and counts today only', () async {
    final now = DateTime(2026, 12, 20, 10);
    final store = MemoryStore();
    final repo = CareRepository(store);
    await repo.saveRoutines([
      const CareRoutine(id: 'water', kind: CareKind.water, name: 'Drink water'),
    ]);
    final c = CareController(repo, clock: () => now);
    await c.load();
    await c.markDone('water');
    expect(c.todayCount('water'), 1);
    expect(c.lastDone('water'), now);
  });

  test('refill date is stored and can be cleared', () async {
    final store = MemoryStore();
    final repo = CareRepository(store);
    final c = CareController(repo);
    await c.load();
    await c.setRefill(DateTime(2027, 1, 5));
    expect(c.refillIso, DateTime(2027, 1, 5).toIso8601String());
    await c.setRefill(null);
    expect(c.refillIso, isNull);
  });
}
