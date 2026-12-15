import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_session.dart' as history;
import 'package:solnest/mini_apps/move/data/move_repository.dart';

void main() {
  test('legacy integer entries load with the epoch date', () async {
    final store = MemoryStore();
    final repository = MoveRepository(store);
    await store.writeList(MoveRepository.key, ['12', '8']);

    expect(await repository.load(), [12, 8]);
    final sessions = await repository.loadSessions();
    expect(sessions.map((session) => session.count), [12, 8]);
    expect(sessions.map((session) => session.day), [
      DateTime(1970),
      DateTime(1970),
    ]);
  });

  test('new session entries round-trip as JSON under the existing key', () async {
    final store = MemoryStore();
    final repository = MoveRepository(
      store,
      clock: () => DateTime(2026, 12, 14, 16, 20),
    );
    await repository.save(12);

    expect(await store.readList(MoveRepository.key), [
      '{"count":12,"day":"2026-12-14"}',
    ]);
    expect(await repository.loadSessions(), [
      history.MoveSession(count: 12, day: DateTime(2026, 12, 14)),
    ]);
    expect(await repository.load(), [12]);
  });

  test('session encoding round-trips the date only', () {
    final original = history.MoveSession(
      count: 15,
      day: DateTime(2026, 12, 14, 23, 59),
    );

    final decoded = history.MoveSession.decode(original.encode());

    expect(decoded?.count, 15);
    expect(decoded?.day, DateTime(2026, 12, 14));
  });

  test('saving uses the injected current date', () async {
    final store = MemoryStore();
    final today = DateTime(2026, 12, 14, 10, 30);
    final repository = MoveRepository(store, clock: () => today);
    await repository.save(4);

    expect((await repository.loadSessions()).single.day, DateTime(2026, 12, 14));
  });

  test('invalid history entries are ignored', () async {
    final store = MemoryStore();
    final repository = MoveRepository(store);
    await store.writeList(MoveRepository.key, ['bad', '{"count":2}']);

    expect(await repository.loadSessions(), isEmpty);
  });
}
