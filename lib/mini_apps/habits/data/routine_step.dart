import 'dart:convert';

class RoutineStep {
  const RoutineStep({required this.id, required this.text});

  final int id;
  final String text;

  String encode() => jsonEncode({'id': id, 'text': text});

  static RoutineStep? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return RoutineStep(id: map['id'] as int, text: map['text'] as String);
    } catch (_) {
      return null;
    }
  }
}
