import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/wins/data/win_repository.dart';
import 'package:solnest/mini_apps/wins/logic/wins_controller.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  WinsController make(MemoryStore store, {DateTime Function()? clock}) =>
      WinsController(WinRepository(store), clock: clock ?? () => now);

  test('adds a win for today and persists it', () async {
    final store = MemoryStore();
    final c = make(store);
    final result = await c.add('Finished a hard email');
    expect(result, AddWinResult.added);
    expect(c.todayWins.single.text, 'Finished a hard email');

    final reloaded = make(store);
    await reloaded.load();
    expect(reloaded.todayWins.single.text, 'Finished a hard email');
  });

  test('rejects empty text', () async {
    final c = make(MemoryStore());
    final result = await c.add('   ');
    expect(result, AddWinResult.empty);
    expect(c.todayWins, isEmpty);
  });

  test('rejects the fourth win for the same day', () async {
    final c = make(MemoryStore());
    expect(await c.add('One'), AddWinResult.added);
    expect(await c.add('Two'), AddWinResult.added);
    expect(await c.add('Three'), AddWinResult.added);
    expect(c.canAddToday, isFalse);
    expect(await c.add('Four'), AddWinResult.dayFull);
    expect(c.todayWins.length, 3);
  });

  test('delete removes a win', () async {
    final c = make(MemoryStore());
    await c.add('Win');
    final id = c.todayWins.single.id;
    await c.delete(id);
    expect(c.todayWins, isEmpty);
  });

  test('groups by day newest first', () async {
    var clock = DateTime(2026, 12, 10, 9, 0);
    final store = MemoryStore();
    final c = WinsController(WinRepository(store), clock: () => clock);
    await c.add('Yesterday');
    clock = DateTime(2026, 12, 11, 9, 0);
    await c.add('Today first');
    clock = DateTime(2026, 12, 11, 9, 1);
    await c.add('Today second');

    final byDay = c.winsByDay();
    final days = byDay.keys.toList()..sort((a, b) => b.compareTo(a));
    expect(days[0], DateTime(2026, 12, 11));
    expect(days[1], DateTime(2026, 12, 10));
    expect(byDay[DateTime(2026, 12, 11)]!.map((w) => w.text).toList(),
        ['Today second', 'Today first']);
  });

  test('last 7 days includes empty days', () async {
    final c = make(MemoryStore());
    final days = c.last7Days();
    expect(days.length, 7);
    expect(days.first, DateTime(2026, 12, 11));
    expect(days.last, DateTime(2026, 12, 5));
    for (final day in days) {
      expect(c.winsForDay(day), isEmpty);
    }
  });

  test('enforces 200 character limit', () async {
    final c = make(MemoryStore());
    final ok = 'a' * 200;
    final tooLong = 'a' * 201;
    expect(await c.add(ok), AddWinResult.added);
    expect(await c.add(tooLong), AddWinResult.tooLong);
    expect(c.todayWins.length, 1);
  });
}
