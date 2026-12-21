import 'package:flutter/services.dart';

import '../../../core/settings/app_settings.dart';
import '../../../core/storage/key_value_store.dart';

typedef FocusCueAction = Future<void> Function();

/// Gentle end cue that follows the Sound and Vibration settings.
class FocusEndCue {
  FocusEndCue(this._store, {FocusCueAction? vibrate, FocusCueAction? sound})
      : _vibrate = vibrate ?? HapticFeedback.vibrate,
        _sound = sound ?? (() => SystemSound.play(SystemSoundType.alert));

  final KeyValueStore _store;
  final FocusCueAction _vibrate;
  final FocusCueAction _sound;

  Future<void> play() async {
    await _store.refresh();
    if (!await _store.readBool(AppSettings.vibrationOffKey)) await _vibrate();
    if (!await _store.readBool(AppSettings.soundOffKey)) await _sound();
  }
}
