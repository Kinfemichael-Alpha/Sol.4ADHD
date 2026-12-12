import 'dart:convert';

class HabitLogEntry {
  const HabitLogEntry({
    required this.habitId,
    required this.date,
    required this.status,
  });

  final int habitId;
  final DateTime date;
  final String status;

  String encode() => jsonEncode({
        'habitId': habitId,
        'date': date.millisecondsSinceEpoch,
        'status': status,
      });

  static HabitLogEntry? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return HabitLogEntry(
        habitId: map['habitId'] as int,
        date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
        status: map['status'] as String,
      );
    } catch (_) {
      return null;
    }
  }
}