import '../storage/key_value_store.dart';

const thoughtListKey = 'brain_dump.thoughts';
const maxCapturedThoughtLength = 500;

/// Saves a short thought as the newest Brain Dump item. Shared by the share
/// sheet and the focus "parking lot" so neither mini app imports the other.
Future<bool> captureThought(KeyValueStore store, String raw) async {
  final clean = raw.trim();
  if (clean.isEmpty || clean.length > 5000) return false;
  final text = clean.length > maxCapturedThoughtLength
      ? clean.substring(0, maxCapturedThoughtLength)
      : clean;
  await store.refresh();
  final current = await store.readList(thoughtListKey);
  await store.writeList(thoughtListKey, [text, ...current]);
  return true;
}
