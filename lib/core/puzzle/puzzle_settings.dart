import '../storage/key_value_store.dart';
import 'puzzle_kind.dart';

/// How hard the alarm puzzle is and which kinds may appear. Level 0 is off.
class PuzzleSettings {
  PuzzleSettings(this._store);

  static const levelKey = 'puzzle.level';
  static const kindsKey = 'puzzle.kinds';

  final KeyValueStore _store;

  Future<int> level() async {
    await _store.refresh();
    final value = int.tryParse(await _store.readString(levelKey) ?? '') ?? 0;
    return value < 0 ? 0 : (value > 5 ? 5 : value);
  }

  Future<void> setLevel(int level) => _store.writeString(levelKey, '$level');

  /// Empty means every kind.
  Future<Set<PuzzleKind>> kinds() async {
    final names = await _store.readList(kindsKey);
    return {
      for (final k in PuzzleKind.values)
        if (names.contains(k.name)) k,
    };
  }

  Future<void> setKinds(Set<PuzzleKind> kinds) =>
      _store.writeList(kindsKey, [for (final k in kinds) k.name]);
}
