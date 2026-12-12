import 'dart:convert';

class Win {
  const Win({required this.id, required this.text, required this.day});

  final int id;
  final String text;
  final DateTime day;

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  String encode() => jsonEncode({
        'id': id,
        'text': text,
        'day': dateOnly(day).millisecondsSinceEpoch,
      });

  static Win? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final text = (map['text'] as String).trim();
      if (text.isEmpty || text.length > 200) return null;
      return Win(
        id: map['id'] as int,
        text: text,
        day: DateTime.fromMillisecondsSinceEpoch(map['day'] as int),
      );
    } catch (_) {
      return null;
    }
  }
}
