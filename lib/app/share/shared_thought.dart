import '../../core/storage/key_value_store.dart';
import '../../mini_apps/brain_dump/data/thought_repository.dart';

const maxSharedThoughtLength = 500;

/// Saves shared text as the newest Brain Dump thought.
/// Returns false when there is nothing worth saving.
Future<bool> saveSharedThought(KeyValueStore store, String raw) async {
  final clean = raw.trim();
  if (clean.isEmpty) return false;
  final text = clean.length > maxSharedThoughtLength
      ? clean.substring(0, maxSharedThoughtLength)
      : clean;
  final repository = ThoughtRepository(store);
  await store.refresh();
  await repository.save([text, ...await repository.load()]);
  return true;
}
