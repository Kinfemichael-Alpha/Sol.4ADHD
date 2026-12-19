import 'package:flutter/services.dart';

import '../../../core/settings/app_settings.dart';
import '../../../core/storage/key_value_store.dart';

typedef CueAction = Future<void> Function();

/// Gentle vibration and system sound when the visual timer reaches zero.
/// Both follow the Sound and Vibration choices in Settings.
class TimerEndCue {
  TimerEndCue(this._store, {CueAction? vibrate, CueAction? sound})
      : _vibrate = vibrate ?? HapticFeedback.vibrate,
        _sound = sound ?? (() => SystemSound.play(SystemSoundType.alert));

  final KeyValueStore _store;
  final CueAction _vibrate;
  final CueAction _sound;

  Future<void> play() async {
    await _store.refresh();
    if (!await _store.readBool(AppSettings.vibrationOffKey)) await _vibrate();
    if (!await _store.readBool(AppSettings.soundOffKey)) await _sound();
  }
}