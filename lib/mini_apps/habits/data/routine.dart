import 'dart:convert';

import 'routine_step.dart';

class Routine {
  const Routine({required this.id, required this.name, this.steps = const []});

  final int id;
  final String name;
  final List<RoutineStep> steps;

  Routine copyWith({String? name, List<RoutineStep>? steps}) =>
      Routine(id: id, name: name ?? this.name, steps: steps ?? this.steps);

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'steps': [for (final s in steps) jsonDecode(s.encode())],
      });

  static Routine? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final list = map['steps'] as List<dynamic>? ?? const [];
      final steps = list
          .map((s) => RoutineStep.decode(jsonEncode(s)))
          .whereType<RoutineStep>()
          .toList();
      return Routine(
        id: map['id'] as int,
        name: map['name'] as String,
        steps: steps,
      );
    } catch (_) {
      return null;
    }
  }
}
