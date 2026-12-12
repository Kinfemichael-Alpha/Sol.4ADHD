import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/body_doubling/data/body_double_repository.dart';
import 'package:solnest/mini_apps/body_doubling/data/body_double_session.dart';
import 'package:solnest/mini_apps/body_doubling/logic/body_double_controller.dart';
import 'package:solnest/mini_apps/body_doubling/logic/body_double_engine.dart';
import 'package:solnest/mini_apps/body_doubling/logic/partner_message.dart';
import 'package:solnest/mini_apps/body_doubling/logic/partner_state.dart';

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 5));

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  group('partner messages', () {
    test('change as time passes', () {
      expect(partnerMessageFor(PartnerState.idle, 0), contains('Tell me'));
      expect(partnerMessageFor(PartnerState.active, 0), contains('Started'));
      expect(partnerMessageFor(PartnerState.active, 120), contains('great'));
      expect(partnerMessageFor(PartnerState.active, 400), contains('Halfway'));
      expect(partnerMessageFor(PartnerState.active, 900), contains('Almost'));
      expect(partnerMessageFor(PartnerState.finished, 0), contains('Done'));
    });
  });

  group('BodyDoubleEngine', () {
    late BodyDoubleEngine engine;

    setUp(() => engine = BodyDoubleEngine(startDelay: Duration.zero));
    tearDown(() => engine.dispose());

    test('does not start without a task', () {
      engine.startSession();
      expect(engine.state, PartnerState.idle);
    });

    test('starts waiting then becomes active', () async {
      engine.setTask(' Study ');
      engine.setDuration(15);
      engine.startSession();

      expect(engine.task, 'Study');
      expect(engine.state, PartnerState.waiting);

      await settle();
      expect(engine.state, PartnerState.active);
      expect(engine.secondsRemaining, 900);
      expect(engine.isActive, isTrue);
    });

    test('finishing records the task', () async {
      String? task;
      int? minutes;
      engine.onFinished = (t, m) {
        task = t;
        minutes = m;
      };
      engine.setTask('Study');
      engine.startSession();
      await settle();
      engine.finishEarly();

      expect(engine.state, PartnerState.finished);
      expect(task, 'Study');
      expect(minutes, 0);
    });

    test('reset clears the session', () async {
      engine.setTask('Study');
      engine.startSession();
      await settle();
      engine.reset();

      expect(engine.state, PartnerState.idle);
      expect(engine.task, isEmpty);
      expect(engine.secondsRemaining, 0);
      expect(engine.elapsedSeconds, 0);
    });

    test('duration is clamped', () {
      engine.setDuration(1);
      expect(engine.durationMinutes, 5);
      engine.setDuration(500);
      expect(engine.durationMinutes, 120);
    });
  });

  group('BodyDoubleController', () {
    test('completed sessions are saved', () async {
      final store = MemoryStore();
      final c = BodyDoubleController(
        BodyDoubleRepository(store),
        clock: () => now,
        startDelay: Duration.zero,
      );
      addTearDown(c.dispose);

      c.setTask('Clean desk');
      c.startSession();
      await settle();
      c.finishEarly();
      await Future<void>.delayed(Duration.zero);

      expect(c.history, hasLength(1));
      expect(c.history.single.task, 'Clean desk');
      expect(c.recentSessions.single.task, 'Clean desk');

      final reloaded = BodyDoubleController(
        BodyDoubleRepository(store),
        clock: () => now,
      );
      addTearDown(reloaded.dispose);
      await reloaded.load();
      expect(reloaded.history.single.task, 'Clean desk');
    });

    test('recent sessions are newest first and capped at ten', () async {
      final store = MemoryStore();
      final repo = BodyDoubleRepository(store);
      await repo.save([
        for (var i = 0; i < 12; i++)
          BodyDoubleSession(
            id: i,
            task: 'Task $i',
            startedAt: now.subtract(Duration(days: i)),
            durationMinutes: 10,
            completed: true,
          ),
      ]);

      final c = BodyDoubleController(repo, clock: () => now);
      addTearDown(c.dispose);
      await c.load();

      expect(c.recentSessions, hasLength(10));
      expect(c.recentSessions.first.task, 'Task 0');
      expect(c.recentSessions.last.task, 'Task 9');
    });
  });
}
