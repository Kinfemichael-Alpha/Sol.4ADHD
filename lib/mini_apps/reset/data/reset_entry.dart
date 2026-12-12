import 'dart:convert';

class ResetEntry {
  const ResetEntry({
    required this.id,
    required this.felt,
    required this.timestamp,
    this.note = '',
  });

  final int id;
  final String felt; // overwhelmed, stuck, frustrated, tired, anxious, other
  final DateTime timestamp;
  final String note;

  String encode() => jsonEncode({
        'id': id,
        'felt': felt,
        'time': timestamp.millisecondsSinceEpoch,
        'note': note,
      });

  static ResetEntry? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return ResetEntry(
        id: map['id'] as int,
        felt: (map['felt'] as String?) ?? 'other',
        timestamp: DateTime.fromMillisecondsSinceEpoch(map['time'] as int),
        note: (map['note'] as String?) ?? '',
      );
    } catch (_) {
      return null;
    }
  }
}
