import 'dart:convert';

class BodyDoubleSession {
  const BodyDoubleSession({
    required this.id,
    required this.task,
    required this.startedAt,
    required this.durationMinutes,
    this.completed = false,
  });

  final int id;
  final String task;
  final DateTime startedAt;
  final int durationMinutes;
  final bool completed;

  String encode() => jsonEncode({
        'id': id,
        'task': task,
        'started': startedAt.millisecondsSinceEpoch,
        'duration': durationMinutes,
        'done': completed,
      });

  static BodyDoubleSession? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final task = (map['task'] as String).trim();
      if (task.isEmpty || task.length > 200) return null;
      return BodyDoubleSession(
        id: map['id'] as int,
        task: task,
        startedAt: DateTime.fromMillisecondsSinceEpoch(map['started'] as int),
        durationMinutes: map['duration'] as int,
        completed: map['done'] as bool,
      );
    } catch (_) {
      return null;
    }
  }
}
