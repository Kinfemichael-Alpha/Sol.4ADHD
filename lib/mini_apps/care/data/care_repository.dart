import '../../../core/storage/key_value_store.dart';
import 'care_models.dart';

class CareRepository {
  CareRepository(this._store);

  static const routinesKey = 'care.routines';
  static const logKey = 'care.log';
  static const refillKey = 'care.refill';
  static const windDownKey = 'care.winddown';

  final KeyValueStore _store;

  Future<List<CareRoutine>> loadRoutines() async {
    await _store.refresh();
    final raw = await _store.readList(routinesKey);
    return raw.map(CareRoutine.decode).whereType<CareRoutine>().toList();
  }

  Future<void> saveRoutines(List<CareRoutine> items) =>
      _store.writeList(routinesKey, [for (final r in items) r.encode()]);

  Future<List<CareLogEntry>> loadLog() async {
    await _store.refresh();
    final raw = await _store.readList(logKey);
    return raw.map(CareLogEntry.decode).whereType<CareLogEntry>().toList();
  }

  Future<void> saveLog(List<CareLogEntry> items) =>
      _store.writeList(logKey, [for (final e in items) e.encode()]);

  Future<String?> loadRefill() async {
    await _store.refresh();
    return _store.readString(refillKey);
  }

  Future<void> saveRefill(String? isoDate) async {
    if (isoDate == null || isoDate.isEmpty) {
      await _store.writeString(refillKey, '');
      return;
    }
    await _store.writeString(refillKey, isoDate);
  }

  Future<List<String>> loadWindDownDone() async {
    await _store.refresh();
    return _store.readList(windDownKey);
  }

  Future<void> saveWindDownDone(List<String> items) =>
      _store.writeList(windDownKey, items);
}
