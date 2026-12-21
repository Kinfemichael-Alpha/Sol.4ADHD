import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/rhythm/data/rhythm_repository.dart';
import 'package:solnest/mini_apps/rhythm/logic/rhythm_controller.dart';

void main() {
  final now = DateTime(2026, 12, 20, 9);

  test('valid observations persist and produce stats', () async {
    final repo = RhythmRepository(MemoryStore());
    final c = RhythmController(repo, clock: () => now);
    await c.load();
    await c.add(task: '  Pay bills ', minutes: 20, hour: 10, snoozes: 1);
    await c.add(task: 'Pay bills', minutes: 30, hour: 11, snoozes: 2);
    expect(c.observations.length, 2);
    expect(c.stats.single.samples, 2);
    expect(c.stats.single.task, 'Pay bills');

    final reload = RhythmController(repo, clock: () => now);
    await reload.load();
    expect(reload.observations.length, 2);
    expect(reload.stats.single.medianMinutes, 30);
  });

  test('invalid observations are ignored', () async {
    final repo = RhythmRepository(MemoryStore());
    final c = RhythmController(repo, clock: () => now);
    await c.load();
    await c.add(task: '   ', minutes: 20, hour: 10, snoozes: 0);
    await c.add(task: 'Task', minutes: 0, hour: 10, snoozes: 0);
    await c.add(task: 'Task', minutes: 20, hour: 25, snoozes: 0);
    await c.add(task: 'Task', minutes: 20, hour: 10, snoozes: -1);
    expect(c.observations, isEmpty);
    expect(c.stats, isEmpty);
  });
}
