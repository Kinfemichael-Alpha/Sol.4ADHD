import 'dart:convert';

class Reminder {
  const Reminder({
    required this.id,
    required this.text,
    required this.due,
    this.done = false,
  });

  final int id;
  final String text;
  final DateTime due;
  final bool done;

  Reminder copyWith({String? text, DateTime? due, bool? done}) => Reminder(
        id: id,
        text: text ?? this.text,
        due: due ?? this.due,
        done: done ?? this.done,
      );

  String encode() => jsonEncode({
        'id': id,
        'text': text,
        'due': due.millisecondsSinceEpoch,
        'done': done,
      });

  static Reminder? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return Reminder(
        id: map['id'] as int,
        text: map['text'] as String,
        due: DateTime.fromMillisecondsSinceEpoch(map['due'] as int),
        done: map['done'] as bool? ?? false,
      );
    } catch (_) {
      return null;
    }
  }
}
