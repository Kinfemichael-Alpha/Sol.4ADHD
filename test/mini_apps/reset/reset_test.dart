import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reset/data/reset_entry.dart';
import 'package:solnest/mini_apps/reset/data/reset_repository.dart';
import 'package:solnest/mini_apps/reset/logic/relative_time.dart';
import 'package:solnest/mini_apps/reset/logic/reset_controller.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  ResetController make(MemoryStore store) =>
      ResetController(ResetRepository(store), clock: () => now);

  test('saving needs a feeling', () async {
    final c = make(MemoryStore());
    c.setNote('A note without a feeling');
    await c.saveEntry();
    expect(c.history, isEmpty);
  });

  test('saves the selected feeling and note', () async {
    final store = MemoryStore();
    final c = make(store);
    c.selectFeeling('Overwhelmed');
    c.setNote('  Too many tabs open  ');
    await c.saveEntry();

    expect(c.history.single.felt, 'Overwhelmed');
    expect(c.history.single.note, 'Too many tabs open');
    expect(c.history.single.timestamp, now);

    final reloaded = make(store);
    await reloaded.load();
    expect(reloaded.history.single.felt, 'Overwhelmed');
  });

  test('resetSelection clears the form', () {
    final c = make(MemoryStore());
    c.selectFeeling('Stuck');
    c.setNote('note');
    c.resetSelection();

    expect(c.selectedFeeling, isEmpty);
    expect(c.note, isEmpty);
  });

  test('recent entries are newest first', () async {
    final store = MemoryStore();
    final repo = ResetRepository(store);
    await repo.save([
      for (var i = 0; i < 7; i++)
        ResetEntry(
          id: i,
          felt: 'Tired',
          timestamp: now.subtract(Duration(hours: i)),
        ),
    ]);

    final c = make(store);
    await c.load();
    expect(c.recentEntries, hasLength(5));
    expect(c.recentEntries.first.id, 0);
    expect(c.recentEntries.last.id, 4);
  });

  test('top feeling counts entries', () async {
    final store = MemoryStore();
    final repo = ResetRepository(store);
    await repo.save([
      ResetEntry(id: 1, felt: 'Stuck', timestamp: now),
      ResetEntry(id: 2, felt: 'Stuck', timestamp: now),
      ResetEntry(id: 3, felt: 'Tired', timestamp: now),
    ]);

    final c = make(store);
    await c.load();
    expect(c.feelingCounts['Stuck'], 2);
    expect(c.topFeeling, 'Stuck');
  });

  test('relative time reads naturally', () {
    expect(relativeTime(now, now), 'now');
    expect(relativeTime(now.subtract(const Duration(minutes: 5)), now), '5m ago');
    expect(relativeTime(now.subtract(const Duration(hours: 3)), now), '3h ago');
    expect(relativeTime(now.subtract(const Duration(days: 2)), now), '2d ago');
  });

  test('entry json round trip', () {
    final entry = ResetEntry(
      id: 9,
      felt: 'Anxious',
      timestamp: now,
      note: 'before review',
    );
    final decoded = ResetEntry.decode(entry.encode())!;
    expect(decoded.id, 9);
    expect(decoded.felt, 'Anxious');
    expect(decoded.timestamp, now);
    expect(decoded.note, 'before review');
    expect(ResetEntry.decode('not json'), isNull);
  });
}
