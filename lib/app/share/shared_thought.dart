import '../../core/capture/thought_capture.dart';
import '../../core/storage/key_value_store.dart';

const int maxSharedThoughtLength = maxCapturedThoughtLength;

Future<bool> saveSharedThought(KeyValueStore store, String raw) =>
    captureThought(store, raw);
