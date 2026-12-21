abstract interface class SpeechSink {
  Future<bool> speak(String text);
  Future<void> stop();
}
