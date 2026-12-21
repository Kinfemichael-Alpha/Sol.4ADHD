import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/speech/on_device_speaker.dart';
import 'package:solnest/core/speech/speech_sink.dart';

class FakeSpeechSink implements SpeechSink {
  final spoken = <String>[];
  int stops = 0;

  @override
  Future<bool> speak(String text) async {
    spoken.add(text);
    return true;
  }

  @override
  Future<void> stop() async => stops++;
}

void main() {
  test('does nothing unless enabled', () async {
    final sink = FakeSpeechSink();
    final speaker = OnDeviceSpeaker(sink);
    expect(await speaker.read('  Open the bill  ', enabled: false), isFalse);
    expect(sink.spoken, isEmpty);
    expect(await speaker.read('   ', enabled: true), isFalse);
    expect(sink.spoken, isEmpty);
  });

  test('speaks trimmed text using the on-device sink only', () async {
    final sink = FakeSpeechSink();
    final speaker = OnDeviceSpeaker(sink);
    expect(await speaker.read('  Open the bill  ', enabled: true), isTrue);
    expect(sink.spoken, ['Open the bill']);
  });

  test('long text is shortened before speaking', () async {
    final sink = FakeSpeechSink();
    final speaker = OnDeviceSpeaker(sink);
    await speaker.read('x' * 500, enabled: true);
    expect(sink.spoken.single.length, maxSpokenLength + 3);
    expect(sink.spoken.single.endsWith('...'), isTrue);
  });

  test('stop reaches the sink', () async {
    final sink = FakeSpeechSink();
    await OnDeviceSpeaker(sink).stop();
    expect(sink.stops, 1);
  });
}
