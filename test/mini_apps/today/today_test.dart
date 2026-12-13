import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/today/data/today_item.dart';
import 'package:solnest/mini_apps/today/data/today_repository.dart';
import 'package:solnest/mini_apps/today/logic/today_controller.dart';

void main() {
  var now = DateTime(2026, 12, 11, 9, 0);

  TodayController make(MemoryStore store) =>
      TodayController(TodayRepository(store), clock: () => now);

  setUp(() => now = DateTime(2026, 12, 11, 9, 0));

  test('adds an item and persists it', () async {
    final store = MemoryStore();
    final c = make(store);
    expect(await c.add(' Send the email '), AddTodayResult.added);
    expect(c.todayItems.single.text, 'Send the email');

    final reloaded = make(store);
    await reloaded.load();
    expect(reloaded.todayItems.single.text, 'Send the email');
  });

  test('rejects empty and too long text', () async {
    final c = make(MemoryStore());
    expect(await c.add('   '), AddTodayResult.empty);
    expect(await c.add('a' * 201), AddTodayResult.tooLong);
    expect(c.todayItems, isEmpty);
  });

  test('allows only three pending items', () async {
    final c = make(MemoryStore());
    expect(await c.add('One'), AddTodayResult.added);
    expect(await c.add('Two'), AddTodayResult.added);
    expect(await c.add('Three'), AddTodayResult.added);
    expect(c.canAddMore, isFalse);
    expect(await c.add('Four'), AddTodayResult.dayFull);
    expect(c.todayItems, hasLength(3));
    expect(c.remainingSlots, 0);
  });

  test('completing an item frees a slot', () async {
    final c = make(MemoryStore());
    await c.add('One');
    await c.add('Two');
    await c.add('Three');
    await c.toggle(c.todayItems.first);

    expect(c.doneItems, hasLength(1));
    expect(c.canAddMore, isTrue);
    expect(await c.add('Four'), AddTodayResult.added);
  });

  test('toggle sets and clears doneAt', () async {
    final c = make(MemoryStore());
    await c.add('One');
    final item = c.todayItems.single;

    await c.toggle(item);
    expect(c.doneItems.single.done, isTrue);
    expect(c.doneItems.single.doneAt, now);

    await c.toggle(c.doneItems.single);
    expect(c.pendingItems.single.done, isFalse);
    expect(c.pendingItems.single.doneAt, isNull);
  });

  test('summary text reflects progress', () async {
    final c = make(MemoryStore());
    expect(c.summaryText, 'Nothing planned yet.');

    await c.add('One');
    expect(c.summaryText, '1 thing planned today.');

    await c.add('Two');
    await c.toggle(c.todayItems.first);
    expect(c.summaryText, '1 of 2 done.');

    await c.toggle(c.pendingItems.single);
    expect(c.summaryText, 'All 2 done! Amazing.');
  });

  test('clearDone removes completed items only', () async {
    final c = make(MemoryStore());
    await c.add('One');
    await c.add('Two');
    await c.toggle(c.todayItems.first);
    await c.clearDone();

    expect(c.todayItems, hasLength(1));
    expect(c.todayItems.single.text, 'Two');
  });

  test('a new day starts with an empty list', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.add('Yesterday task');
    now = DateTime(2026, 12, 12, 8, 0);

    final reloaded = make(store);
    await reloaded.load();
    expect(reloaded.todayItems, isEmpty);
    expect(reloaded.summaryText, 'Nothing planned yet.');
    expect(await TodayRepository(store).load(), isEmpty);
  });

  test('item json round trip', () {
    final item = TodayItem(
      id: 3,
      text: 'Call mom',
      createdAt: DateTime(2026, 12, 11, 9, 30),
      done: true,
      doneAt: DateTime(2026, 12, 11, 10, 0),
    );
    final decoded = TodayItem.decode(item.encode())!;
    expect(decoded.id, 3);
    expect(decoded.text, 'Call mom');
    expect(decoded.done, isTrue);
    expect(decoded.doneAt, DateTime(2026, 12, 11, 10, 0));
  });

  test('item decode rejects empty text', () {
    expect(TodayItem.decode('{"id":1,"text":"","created":0,"done":false}'),
        isNull);
  });
}
