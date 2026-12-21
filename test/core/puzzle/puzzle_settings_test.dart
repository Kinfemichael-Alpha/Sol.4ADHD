import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/puzzle/puzzle_kind.dart';
import 'package:solnest/core/puzzle/puzzle_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  test('defaults to off with no chosen kinds', () async {
    final s = PuzzleSettings(MemoryStore());
    expect(await s.level(), 0);
    expect(await s.kinds(), isEmpty);
  });

  test('level and kinds are saved', () async {
    final store = MemoryStore();
    final s = PuzzleSettings(store);
    await s.setLevel(4);
    await s.setKinds({PuzzleKind.memory, PuzzleKind.math});
    final again = PuzzleSettings(store);
    expect(await again.level(), 4);
    expect(await again.kinds(), {PuzzleKind.memory, PuzzleKind.math});
  });

  test('out-of-range levels are clamped', () async {
    final store = MemoryStore();
    await store.writeString(PuzzleSettings.levelKey, '99');
    expect(await PuzzleSettings(store).level(), 5);
    await store.writeString(PuzzleSettings.levelKey, '-3');
    expect(await PuzzleSettings(store).level(), 0);
  });
}
