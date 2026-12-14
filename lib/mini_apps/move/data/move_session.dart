import 'dart:convert';

class MoveSession {
  MoveSession({required this.count, required DateTime day})
    : day = DateTime(day.year, day.month, day.day);

  final int count;
  final DateTime day;

  String encode() => jsonEncode({
    'count': count,
    'day': '${day.year.toString().padLeft(4, '0')}-'
        '${day.month.toString().padLeft(2, '0')}-'
        '${day.day.toString().padLeft(2, '0')}',
  });

  static MoveSession? decode(String encoded) {
    final oldCount = int.tryParse(encoded);
    if (oldCount != null) {
      return MoveSession(count: oldCount, day: DateTime(1970));
    }

    try {
      final decoded = jsonDecode(encoded);
      if (decoded is! Map<String, dynamic> ||
          decoded['count'] is! int ||
          decoded['day'] is! String) {
        return null;
      }
      return MoveSession(
        count: decoded['count'] as int,
        day: DateTime.parse(decoded['day'] as String),
      );
    } on FormatException {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is MoveSession && other.count == count && other.day == day;

  @override
  int get hashCode => Object.hash(count, day);
}
