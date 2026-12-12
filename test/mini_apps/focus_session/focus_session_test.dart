import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/focus_session/data/focus_session_repository.dart';
import 'package:solnest/mini_apps/focus_session/logic/focus_phase.dart';
import 'package:solnest/mini_apps/focus_session/logic/focus_session_controller.dart';
import 'package:solnest/mini_apps/focus_session/logic/focus_timer_engine.dart';
import 'package:solnest/mini_apps/focus_session/logic/focus_timer_settings.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  group('FocusTimerSettings', () {
    test('clamps work and break durations', () {
      const settings = FocusTimerSettings();
      expect(settings.withWork(1).workMinutes, 5);
      expect(settings.withWork(500).workMinutes, 120);
      expect(settings.withBreak(0).breakMinutes, 1);
      expect(settings.withBreak(500).breakMinutes, 60);
    });

    test('every fourth break is long', () {
      const settings = FocusTimerSettings();
      expect(settings.isLongBreak(1), isFalse);
      expect(settings.isLongBreak(4), isTrue);
      expect(settings.breakLengthFor(4), 15);
      expect(settings.breakLengthFor(8), 15);
      expect(settings.breakLengthFor(3), 5);
    });
  });

  group('FocusTimerEngine', () {
    late FocusTimerEngine engine;

    setUp(() => engine = FocusTimerEngine());
    tearDown(() => engine.dispose());

    test('does not start without a task', () {
      engine.startWork();
      expect(engine.phase, FocusPhase.idle);
      expect(engine.isRunning, isFalse);
    });

    test('startWork starts the countdown', () {
      engine.settings = engine.settings.withWork(15);
      engine.setTask(' Write report ');
      engine.startWork();

      expect(engine.currentTask, 'Write report');
      expect(engine.phase, FocusPhase.working);
      expect(engine.secondsRemaining, 900);
      expect(engine.isRunning, isTrue);
    });

    test('skip completes work and starts a short break', () {
      engine.setTask('Write');
      engine.startWork();
      engine.skip();

      expect(engine.phase, FocusPhase.breakTime);
      expect(engine.completedInCycle, 1);
      expect(engine.breakLengthMinutes, 5);
      expect(engine.secondsRemaining, 300);
    });

    test('pause, resume and stop', () {
      engine.setTask('Write');
      engine.startWork();
      engine.pause();
      expect(engine.isRunning, isFalse);
      expect(engine.phase, FocusPhase.working);

      engine.resume();
      expect(engine.isRunning, isTrue);

      engine.stop();
      expect(engine.phase, FocusPhase.idle);
      expect(engine.secondsRemaining, 0);
    });
  });

  group('FocusSessionController', () {
    late MemoryStore store;
    late FocusSessionController controller;

    setUp(() {
      store = MemoryStore();
      controller = FocusSessionController(
        FocusSessionRepository(store),
        clock: () => now,
      );
    });
    tearDown(() => controller.dispose());

    Future<void> completeOneSession() async {
      controller.setTask('Write report');
      controller.startWork();
      controller.skip();
      await Future<void>.delayed(Duration.zero);
    }

    test('formats time and progress', () {
      controller.setTask('Write');
      controller.startWork();

      expect(controller.timeDisplay, '25:00');
      expect(controller.progress, 0);
      expect(controller.sessionsBeforeLongBreak, 4);
    });

    test('duration cannot change while running', () {
      controller.setTask('Write');
      controller.startWork();
      controller.setWorkMinutes(60);
      expect(controller.workMinutes, 25);
    });

    test('completed work is saved and counted', () async {
      await completeOneSession();

      expect(controller.history, hasLength(1));
      expect(controller.history.single.taskName, 'Write report');
      expect(controller.history.single.durationMinutes, 25);
      expect(controller.todaySessions, hasLength(1));
      expect(controller.todayFocusMinutes, 25);
    });

    test('history survives a reload', () async {
      await completeOneSession();

      final reloaded = FocusSessionController(
        FocusSessionRepository(store),
        clock: () => now,
      );
      addTearDown(reloaded.dispose);
      await reloaded.load();

      expect(reloaded.todaySessions.single.taskName, 'Write report');
    });

    test('sessions on another day are not counted today', () async {
      final yesterday = FocusSessionController(
        FocusSessionRepository(store),
        clock: () => now.subtract(const Duration(days: 1)),
      );
      addTearDown(yesterday.dispose);
      yesterday.setTask('Old task');
      yesterday.startWork();
      yesterday.skip();
      await Future<void>.delayed(Duration.zero);

      final today = FocusSessionController(
        FocusSessionRepository(store),
        clock: () => now,
      );
      addTearDown(today.dispose);
      await today.load();

      expect(today.history, hasLength(1));
      expect(today.todaySessions, isEmpty);
    });
  });
}
