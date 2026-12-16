import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_focus_repository.dart';
import 'package:solnest/mini_apps/move/logic/move_focus_timer.dart';

void main() {
  test('selected length is used for the countdown', () async {
    var now = DateTime(2026, 12, 16, 10);
    final timer = MoveFocusTimer(
      MoveFocusRepository(MemoryStore(), clock: () => now),
    );
    expect(timer.selectMinutes(15), isTrue);
    await timer.start(task: 'Read');
    now = now.add(const Duration(minutes: 1));

    expect(timer.remainingSeconds, 14 * 60);
    expect(timer.task, 'Read');
  });

  test('custom lengths accept only one through 120 minutes', () {
    final timer = MoveFocusTimer(MoveFocusRepository(MemoryStore()));

    expect(timer.selectMinutes(1), isTrue);
    expect(timer.selectMinutes(120), isTrue);
    expect(timer.selectMinutes(0), isFalse);
    expect(timer.selectMinutes(121), isFalse);
  });

  test('running timer restores from stored start time', () async {
    var now = DateTime(2026, 12, 16, 10);
    final store = MemoryStore();
    final first = MoveFocusTimer(
      MoveFocusRepository(store, clock: () => now),
    );
    first.selectMinutes(45);
    await first.start(task: 'Write');
    now = now.add(const Duration(minutes: 7));
    final restored = MoveFocusTimer(
      MoveFocusRepository(store, clock: () => now),
    );

    expect(await restored.restore(), isTrue);
    expect(restored.phase, MoveFocusPhase.running);
    expect(restored.remainingSeconds, 38 * 60);
    expect(restored.task, 'Write');
  });

  test('another round starts a fresh focus period', () async {
    var now = DateTime(2026, 12, 16, 10);
    final timer = MoveFocusTimer(
      MoveFocusRepository(MemoryStore(), clock: () => now),
    );
    timer.selectMinutes(1);
    await timer.start();
    now = now.add(const Duration(minutes: 1));
    timer.refresh();
    await timer.anotherRound();

    expect(timer.phase, MoveFocusPhase.running);
    expect(timer.remainingSeconds, 60);
  });
}
