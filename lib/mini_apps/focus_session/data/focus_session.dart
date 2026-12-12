import 'dart:convert';

class FocusSession {
  const FocusSession({
    required this.id,
    required this.taskName,
    required this.startedAt,
    required this.durationMinutes,
    required this.completed,
  });

  final int id;
  final String taskName;
  final DateTime startedAt;
  final int durationMinutes;
  final bool completed;

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  String encode() => jsonEncode({
        'id': id,
        'task': taskName,
        'started': startedAt.millisecondsSinceEpoch,
        'duration': durationMinutes,
        'done': completed,
      });

  static FocusSession? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final task = (map['task'] as String).trim();
      if (task.isEmpty || task.length > 200) return null;
      return FocusSession(
        id: map['id'] as int,
        taskName: task,
        startedAt: DateTime.fromMillisecondsSinceEpoch(map['started'] as int),
        durationMinutes: map['duration'] as int,
        completed: map['done'] as bool,
      );
    } catch (_) {
      return null;
    }
  }
}
