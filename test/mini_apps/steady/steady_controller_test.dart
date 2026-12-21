import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/steady/data/steady_repository.dart';
import 'package:solnest/mini_apps/steady/logic/energy_rules.dart';
import 'package:solnest/mini_apps/steady/logic/steady_controller.dart';

void main() {
  final now = DateTime(2026, 12, 20, 10);

  test('low check-in shrinks today plan to one action', () async {
    final repo = SteadyRepository(MemoryStore());
    final c = SteadyController(repo, clock: () => now);
    await c.load();
    await c.checkIn(3);
    await c.addAction('Write report');
    await c.addAction('Pay bill');
    expect(c.visibleActions.length, 2);
    await c.checkIn(1);
    expect(c.mode, EnergyMode.low);
    expect(c.actionLimit, 1);
    expect(c.visibleActions.single.text, 'Write report');
    expect(c.remainingSlots, 0);
  });

  test('adding is capped by the current mode', () async {
    final repo = SteadyRepository(MemoryStore());
    final c = SteadyController(repo, clock: () => now);
    await c.load();
    await c.checkIn(1);
    await c.addAction('Drink water');
    await c.addAction('Another task');
    expect(c.visibleActions.length, 1);
  });

  test('check-in and done action persist across reload', () async {
    final repo = SteadyRepository(MemoryStore());
    final c = SteadyController(repo, clock: () => now);
    await c.load();
    await c.checkIn(2);
    await c.addAction('Tiny step');
    await c.toggleAction(c.visibleActions.single.id);
    final reload = SteadyController(repo, clock: () => now);
    await reload.load();
    expect(reload.todayCheckIn?.level, 2);
    expect(reload.mode, EnergyMode.okay);
    expect(reload.visibleActions.single.done, isTrue);
    expect(reload.doneToday, 1);
  });
}
