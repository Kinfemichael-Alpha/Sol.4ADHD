import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/focus/logic/focus_end_cue.dart';

void main() {
  test('end cue follows the Sound and Vibration settings', () async {
    final store = MemoryStore();
    var vibrations = 0;
    var sounds = 0;
    final cue = FocusEndCue(
      store,
      vibrate: () async => vibrations++,
      sound: () async => sounds++,
    );

    await cue.play();
    expect(vibrations, 1);
    expect(sounds, 1);

    await store.writeBool(AppSettings.soundOffKey, true);
    await cue.play();
    expect(vibrations, 2);
    expect(sounds, 1);

    await store.writeBool(AppSettings.vibrationOffKey, true);
    await cue.play();
    expect(vibrations, 2);
    expect(sounds, 1);
  });
}
