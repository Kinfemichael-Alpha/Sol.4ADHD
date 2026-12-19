import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/visual_timer/logic/timer_end_cue.dart';

void main() {
  test('cue plays vibration and sound by default', () async {
    var vibrations = 0;
    var sounds = 0;
    final cue = TimerEndCue(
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
    await TimerEndCue(
      store,
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    ).play();
    expect([vibrations, sounds], [1, 0]);

    await store.writeBool(AppSettings.vibrationOffKey, true);
    await TimerEndCue(
      store,
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    ).play();
    expect([vibrations, sounds], [1, 0]);
  });
}