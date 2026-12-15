import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/energy_repository.dart';
import 'package:solnest/mini_apps/habits/data/habit.dart';
import 'package:solnest/mini_apps/habits/logic/energy_controller.dart';
import 'package:solnest/mini_apps/habits/logic/energy_mode.dart';

void main() {
  const habits = [
    Habit(id: 1, name: 'Read', tiny: 'Read 1 page'),
    Habit(id: 2, name: 'Walk', tiny: ''),
  ];
  final now = DateTime(2026, 12, 11, 10, 0);

  test('energy 1 shows only tiny habits', () {
    expect(habitsForEnergy(habits, 1).map((h) => h.name), ['Read']);
    expect(showsNormalSteps(1), isFalse);
    expect(isLowEnergy(1), isTrue);
  });

  test('energy 2 shows tiny and normal steps', () {
    expect(habitsForEnergy(habits, 2).length, 2);
    expect(showsNormalSteps(2), isTrue);
    expect(isLowEnergy(2), isFalse);
  });

  test('energy 3 shows all habits', () {
    expect(habitsForEnergy(habits, 3).length, 2);
    expect(showsNormalSteps(3), isTrue);
  });

  test('not set shows all habits', () {
    expect(habitsForEnergy(habits, null).length, 2);
    expect(showsNormalSteps(null), isTrue);
    expect(isLowEnergy(null), isFalse);
  });

  test('energy value is stored per day', () async {
    final store = MemoryStore();
    final repo = EnergyRepository(store);
    final controller = LowEnergyController(repo, clock: () => now);
    await controller.load();
    await controller.setEnergy(1);
    expect(controller.energyFor(), 1);
    expect(controller.energyFor(date: now.add(const Duration(days: 1))), isNull);

    final nextDay = now.add(const Duration(days: 1));
    await controller.setEnergy(3, date: nextDay);
    final reloaded = LowEnergyController(repo, clock: () => now);
    await reloaded.load();
    expect(reloaded.energyFor(), 1);
    expect(reloaded.energyFor(date: nextDay), 3);

    await reloaded.setEnergy(null);
    expect(reloaded.energyFor(), isNull);
    expect(reloaded.energyFor(date: nextDay), 3);
  });
}
