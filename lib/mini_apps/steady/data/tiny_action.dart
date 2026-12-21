import 'dart:convert';

class TinyAction {
  const TinyAction({
    required this.id,
    required this.text,
    this.done = false,
    this.doneAt,
  });

  final String id;
  final String text;
  final bool done;
  final DateTime? doneAt;

  TinyAction copyWith({bool? done, DateTime? doneAt}) => TinyAction(
        id: id,
        text: text,
        done: done ?? this.done,
        doneAt: doneAt ?? this.doneAt,
      );

  String encode() => jsonEncode({
        'id': id,
        'text': text,
        'done': done,
        'doneAt': doneAt?.toIso8601String(),
      });

  static TinyAction? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final id = m['id'] as String?;
      final text = m['text'] as String?;
      if (id == null || text == null) return null;
      return TinyAction(
        id: id,
        text: text,
        done: m['done'] as bool? ?? false,
        doneAt: DateTime.tryParse(m['doneAt'] as String? ?? ''),
      );
    } catch (_) {
      return null;
    }
  }
}
