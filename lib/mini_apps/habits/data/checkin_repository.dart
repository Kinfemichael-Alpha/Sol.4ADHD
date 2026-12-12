import 'dart:convert';

import '../../../core/storage/key_value_store.dart';

class CheckinRepository {
  CheckinRepository(this._store);

  static const key = 'habits.checkin';
  static const checkinKey = 'habits.checkin';

  final KeyValueStore _store;

  Future<DateTime?> lastMorning() => _read('morning');
  Future<DateTime?> lastEvening() => _read('evening');

  Future<bool> markMorning(DateTime date) => _mark('morning', date);
  Future<bool> markEvening(DateTime date) => _mark('evening', date);

  // Aliases.
  Future<DateTime?> loadMorning() => lastMorning();
  Future<DateTime?> readMorning() => lastMorning();
  Future<DateTime?> morningDate() => lastMorning();

  Future<DateTime?> loadEvening() => lastEvening();
  Future<DateTime?> readEvening() => lastEvening();
  Future<DateTime?> eveningDate() => lastEvening();

  Future<bool> saveMorning(DateTime date) => markMorning(date);
  Future<bool> recordMorning(DateTime date) => markMorning(date);
  Future<bool> checkinMorning(DateTime date) => markMorning(date);

  Future<bool> saveEvening(DateTime date) => markEvening(date);
  Future<bool> recordEvening(DateTime date) => markEvening(date);
  Future<bool> checkinEvening(DateTime date) => markEvening(date);

  Future<DateTime?> _read(String field) async {
    await _store.refresh();
    final raw = await _store.readString(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final value = map[field];
      if (value is int) {
        return DateTime.fromMillisecondsSinceEpoch(value);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> _mark(String field, DateTime date) async {
    await _store.refresh();
    final day = DateTime(date.year, date.month, date.day);
    final current = await _read(field);
    if (current != null &&
        current.year == day.year &&
        current.month == day.month &&
        current.day == day.day) {
      return false;
    }
    Map<String, dynamic> map = {};
    final raw = await _store.readString(key);
    if (raw != null && raw.isNotEmpty) {
      try {
        map = (jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        map = {};
      }
    }
    map[field] = day.millisecondsSinceEpoch;
    await _store.writeString(key, jsonEncode(map));
    return true;
  }
}
