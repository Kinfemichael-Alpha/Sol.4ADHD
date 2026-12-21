import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/capture/thought_capture.dart';
import 'package:solnest/core/storage/memory_store.dart';

const brainDumpKey = 'brain_dump.thoughts';

void main() {
  test('parking lot saves a trimmed thought as the newest item', () async {
    final store = MemoryStore();
    await store.writeList(brainDumpKey, ['old']);

    expect(await captureThought(store, '   '), isFalse);
    expect(await captureThought(store, '  Call Sam  '), isTrue);
    expect(await captureThought(store, 'x' * 900), isTrue);
    expect(await captureThought(store, 'y' * 5001), isFalse);

    final saved = await store.readList(brainDumpKey);
    expect(saved.length, 3);
    expect(saved[0].length, maxCapturedThoughtLength);
    expect(saved[1], 'Call Sam');
    expect(saved[2], 'old');
  });
}
