import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/visual_timer/data/duration_memory.dart';

void main() {
  test('no typical length until three timers have finished', () {
    expect(typicalMinutes([25, 25]), isNull);
    expect(typicalMinutes([5, 25, 15]), 15);
  });

  test('records finished lengths and keeps only the last ten', () async {
    final memory = DurationMemory(MemoryStore());
    for (var i = 1; i <= 12; i++) {
      await memory.record(i);
    }
    final all = await memory.load();
    expect(all.length, 10);
    expect(all.first, 3);
    expect(all.last, 12);
  });

  test('ignores zero length', () async {
    final memory = DurationMemory(MemoryStore());
    await memory.record(0);
    expect(await memory.load(), isEmpty);
  });
}
