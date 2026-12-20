import 'dart:convert';

class Bill {
  const Bill({
    required this.id,
    required this.name,
    required this.due,
    this.note = '',
    this.paid = false,
    this.monthly = false,
  });

  final int id;
  final String name;
  final DateTime due;
  final String note;
  final bool paid;
  final bool monthly;

  Bill copyWith({DateTime? due, bool? paid}) => Bill(
        id: id,
        name: name,
        due: due ?? this.due,
        note: note,
        paid: paid ?? this.paid,
        monthly: monthly,
      );

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'due': due.millisecondsSinceEpoch,
        'note': note,
        'paid': paid,
        'monthly': monthly,
      });

  static Bill? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return Bill(
        id: map['id'] as int,
        name: map['name'] as String,
        due: DateTime.fromMillisecondsSinceEpoch(map['due'] as int),
        note: map['note'] as String? ?? '',
        paid: map['paid'] as bool? ?? false,
        monthly: map['monthly'] as bool? ?? false,
      );
    } catch (_) {
      return null;
    }
  }
}
