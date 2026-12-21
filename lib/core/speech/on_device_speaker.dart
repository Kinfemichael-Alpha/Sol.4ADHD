import 'speech_sink.dart';

const maxSpokenLength = 240;

/// Speaks short text with the phone's own TTS engine. Nothing is recorded
/// or sent anywhere; the caller decides whether this is enabled.
class OnDeviceSpeaker {
  const OnDeviceSpeaker(this._sink);

  final SpeechSink _sink;

  Future<bool> read(String text, {required bool enabled}) async {
    if (!enabled) return false;
    final clean = text.trim();
    if (clean.isEmpty) return false;
    final short = clean.length > maxSpokenLength
        ? '${clean.substring(0, maxSpokenLength)}...'
        : clean;
    return _sink.speak(short);
  }

  Future<void> stop() => _sink.stop();
}
