import 'dart:convert';

class Bill {
  const Bill({
    required this.id,
    required this.name,
    required this.amount,
    required this.dueDay,
    this.notes = '',
    this.paidThisMonth = false,
    this.lastPaidAt,
    this.isRecurring = true,
  });

  final int id;
  final String name;
  final double amount;
  final int dueDay; // 1-31
  final String notes;
  final bool paidThisMonth;
  final DateTime? lastPaidAt;
  final bool isRecurring;

  String encode() => jsonEncode({
        'id': id,
        'name': name,
        'amount': amount,
        'dueDay': dueDay,
        'notes': notes,
        'paid': paidThisMonth,
        'lastPaid': lastPaidAt?.millisecondsSinceEpoch,
        'recurring': isRecurring,
      });

  static Bill? decode(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final name = (map['name'] as String).trim();
      if (name.isEmpty || name.length > 100) return null;
      final dueDay = (map['dueDay'] as num).toInt();
      if (dueDay < 1 || dueDay > 31) return null;
      final lastPaidMs = map['lastPaid'] as int?;
      return Bill(
        id: map['id'] as int,
        name: name,
        amount: (map['amount'] as num).toDouble(),
        dueDay: dueDay,
        notes: (map['notes'] as String?) ?? '',
        paidThisMonth: map['paid'] as bool? ?? false,
        lastPaidAt:
            lastPaidMs != null ? DateTime.fromMillisecondsSinceEpoch(lastPaidMs) : null,
        isRecurring: map['recurring'] as bool? ?? true,
      );
    } catch (_) {
      return null;
    }
  }

  Bill copyWith({
    bool? paidThisMonth,
    DateTime? lastPaidAt,
    String? name,
    double? amount,
    int? dueDay,
    String? notes,
    bool? isRecurring,
  }) {
    return Bill(
      id: id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      dueDay: dueDay ?? this.dueDay,
      notes: notes ?? this.notes,
      paidThisMonth: paidThisMonth ?? this.paidThisMonth,
      lastPaidAt: lastPaidAt ?? this.lastPaidAt,
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }

  bool isDueSoon(DateTime now) {
    final day = now.day;
    final daysUntilDue = dueDay - day;
    return daysUntilDue >= 0 && daysUntilDue <= 3 && !paidThisMonth;
  }

  bool isOverdue(DateTime now) {
    return now.day > dueDay && !paidThisMonth;
  }
}
