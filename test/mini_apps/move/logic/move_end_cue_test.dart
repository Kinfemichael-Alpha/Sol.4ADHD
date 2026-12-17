import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_repository.dart';
import 'package:solnest/mini_apps/move/logic/move_controller.dart';
import 'package:solnest/mini_apps/move/logic/move_end_cue.dart';
import 'package:solnest/mini_apps/move/logic/move_session.dart';

void main() {
  test('cue plays vibration and sound by default', () async {
    var vibrations = 0;
    var sounds = 0;
    final cue = MoveEndCue(
      MemoryStore(),
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    );
    await cue.play();
    expect([vibrations, sounds], [1, 1]);
  });

  test('cue respects the Settings switches', () async {
    final store = MemoryStore();
    await store.writeBool(AppSettings.soundOffKey, true);
    var vibrations = 0;
    var sounds = 0;
    await MoveEndCue(
      store,
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    ).play();
    expect([vibrations, sounds], [1, 0]);

    await store.writeBool(AppSettings.vibrationOffKey, true);
    await MoveEndCue(
      store,
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    ).play();
    expect([vibrations, sounds], [1, 0]);
  });

  test('the plank cue is called once when the goal is reached', () async {
    var now = DateTime(2026, 12, 17, 10);
    var cues = 0;
    final controller = MoveController(
      MoveRepository(MemoryStore(), clock: () => now),
      clock: () => now,
      onGoalReached: () => cues++,
    );
    await controller.load();
    await controller.selectExercise(MoveExercise.plank);
    await controller.setGoal(1);
    await controller.start();

    now = now.add(const Duration(seconds: 30));
    controller.tick();
    expect(cues, 0);

    now = now.add(const Duration(seconds: 31));
    controller.tick();
    controller.tick();
    expect(cues, 1);
  });
}
