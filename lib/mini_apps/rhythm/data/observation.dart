import 'dart:convert';

class Observation {
  const Observation({
    required this.id,
    required this.task,
    required this.minutes,
    required this.hour,
    required this.snoozes,
    required this.at,
  });

  final String id;
  final String task;
  final int minutes;
  final int hour;
  final int snoozes;
  final DateTime at;

  bool get valid =>
      task.trim().isNotEmpty &&
      task.trim().length <= 60 &&
      minutes >= 1 &&
      minutes <= 600 &&
      hour >= 0 &&
      hour <= 23 &&
      snoozes >= 0 &&
      snoozes <= 20;

  String encode() => jsonEncode({
        'id': id,
        'task': task,
        'minutes': minutes,
        'hour': hour,
        'snoozes': snoozes,
        'at': at.toIso8601String(),
      });

  static Observation? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final id = m['id'] as String?;
      final task = m['task'] as String?;
      final at = DateTime.tryParse(m['at'] as String? ?? '');
      if (id == null || task == null || at == null) return null;
      final item = Observation(
        id: id,
        task: task,
        minutes: m['minutes'] as int? ?? 0,
        hour: m['hour'] as int? ?? -1,
        snoozes: m['snoozes'] as int? ?? -1,
        at: at,
      );
      return item.valid ? item : null;
    } catch (_) {
      return null;
    }
  }
}
