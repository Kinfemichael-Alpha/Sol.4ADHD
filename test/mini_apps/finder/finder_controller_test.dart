import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/finder/data/finder_repository.dart';
import 'package:solnest/mini_apps/finder/logic/finder_controller.dart';

void main() {
  final now = DateTime(2026, 12, 21, 9, 15);

  test('saving a spot keeps newest first with optional note/photo', () async {
    final repo = FinderRepository(MemoryStore());
    final c = FinderController(repo, clock: () => now);
    await c.load();
    await c.addItem(label: 'Wallet', note: 'blue jacket', photoPath: '/tmp/w.jpg');
    await c.addItem(label: 'Keys', note: '', photoPath: '');

    expect(c.items[0].label, 'Keys');
    expect(c.items[0].photoPath, isNull);
    expect(c.items[1].note, 'blue jacket');
    expect(c.items[1].savedAt, now);

    final reload = FinderController(repo, clock: () => now);
    await reload.load();
    expect(reload.items.map((item) => item.label), ['Keys', 'Wallet']);
  });

  test('did-I-do-it checks toggle and remember confirmation time', () async {
    final repo = FinderRepository(MemoryStore());
    final c = FinderController(repo, clock: () => now);
    await c.load();

    final door = c.checks.firstWhere((check) => check.id == 'door');
    expect(door.done, isFalse);
    await c.toggleCheck('door');
    expect(c.checks.firstWhere((check) => check.id == 'door').lastCheckedAt, now);
    await c.toggleCheck('door');
    expect(c.checks.firstWhere((check) => check.id == 'door').done, isFalse);

    final reload = FinderController(repo, clock: () => now);
    await reload.load();
    expect(reload.checks.any((check) => check.id == 'door'), isTrue);
  });
}
