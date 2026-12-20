import 'dart:convert';

class Bill {
  const Bill({
    required this.id,
    required this.name,
    required this.due,
    this.amount,
    this.paid = false,
    this.paidAt,
    this.reminderDays = 3,
    this.proofNote,
  });

  final String id;
  final String name;
  final DateTime due;
  final String? amount;
  final bool paid;
  final DateTime? paidAt;
  final int reminderDays;
  final String? proofNote;

  Bill copyWith({
    String? amount,
    bool? paid,
    DateTime? paidAt,
    int? reminderDays,
    String? proofNote,
  }) =>
      Bill(
        id: id,
        name: name,
        due: due,
        amount: amount ?? this.amount,
        paid: paid ?? this.paid,
        paidAt: paidAt ?? this.paidAt,
        reminderDays: reminderDays ?? this.reminderDays,
        proofNote: proofNote ?? this.proofNote,
      );

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'due': due.toIso8601String(),
        'amount': amount,
        'paid': paid,
        'paidAt': paidAt?.toIso8601String(),
        'reminderDays': reminderDays,
        'proofNote': proofNote,
      });

  static Bill? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final id = m['id'] as String?;
      final name = m['name'] as String?;
      final due = DateTime.tryParse(m['due'] as String? ?? '');
      if (id == null || name == null || due == null) return null;
      return Bill(
        id: id,
        name: name,
        due: due,
        amount: m['amount'] as String?,
        paid: m['paid'] as bool? ?? false,
        paidAt: DateTime.tryParse(m['paidAt'] as String? ?? ''),
        reminderDays: m['reminderDays'] as int? ?? 3,
        proofNote: m['proofNote'] as String?,
      );
    } catch (_) {
      return null;
    }
  }
}
