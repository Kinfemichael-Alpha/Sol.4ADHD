import 'dart:convert';

class Habit {
  const Habit({
    required this.id,
    required this.name,
    required this.tiny,
    this.best = 0,
  });

  final int id;
  final String name;
  final String tiny;

  /// Longest streak ever for this habit. Old data has no value, so it is 0.
  final int best;

  Habit withBest(int value) =>
      Habit(id: id, name: name, tiny: tiny, best: value);

  Habit copyWith({String? name, String? tiny, int? best}) => Habit(
        id: id,
        name: name ?? this.name,
        tiny: tiny ?? this.tiny,
        best: best ?? this.best,
      );

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'tiny': tiny,
        'best': best,
      });

  static Habit? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return Habit(
        id: map['id'] as int,
        name: map['name'] as String,
        tiny: map['tiny'] as String? ?? '',
        best: map['best'] as int? ?? 0,
      );
    } catch (_) {
      return null;
    }
  }
}
