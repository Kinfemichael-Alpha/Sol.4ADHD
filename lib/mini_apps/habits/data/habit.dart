import 'dart:convert';

class Habit {
  const Habit({required this.id, required this.name, required this.tiny});

  final int id;
  final String name;
  final String tiny;

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'tiny': tiny,
      });

  static Habit? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return Habit(
        id: map['id'] as int,
        name: map['name'] as String,
        tiny: map['tiny'] as String? ?? '',
      );
    } catch (_) {
      return null;
    }
  }
}