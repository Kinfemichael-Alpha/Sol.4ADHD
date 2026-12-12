import 'dart:convert';

class TodayItem {
  const TodayItem({
    required this.id,
    required this.text,
    required this.createdAt,
    this.done = false,
    this.doneAt,
  });

  final int id;
  final String text;
  final DateTime createdAt;
  final bool done;
  final DateTime? doneAt;

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  String encode() => jsonEncode({
        'id': id,
        'text': text,
        'created': createdAt.millisecondsSinceEpoch,
        'done': done,
        'doneAt': doneAt?.millisecondsSinceEpoch,
      });

  static TodayItem? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final text = (map['text'] as String).trim();
      if (text.isEmpty || text.length > 200) return null;
      final doneAtMs = map['doneAt'] as int?;
      return TodayItem(
        id: map['id'] as int,
        text: text,
        createdAt: DateTime.fromMillisecondsSinceEpoch(map['created'] as int),
        done: map['done'] as bool,
        doneAt: doneAtMs != null ? DateTime.fromMillisecondsSinceEpoch(doneAtMs) : null,
      );
    } catch (_) {
      return null;
    }
  }

  TodayItem copyWith({bool? done, DateTime? doneAt}) {
    return TodayItem(
      id: id,
      text: text,
      createdAt: createdAt,
      done: done ?? this.done,
      doneAt: doneAt ?? this.doneAt,
    );
  }
}
