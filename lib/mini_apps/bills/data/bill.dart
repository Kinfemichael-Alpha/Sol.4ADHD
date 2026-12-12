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

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// The due date inside [month], capped to the last day of shorter months.
  DateTime dueDateInMonth(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0).day;
    final day = dueDay > lastDay ? lastDay : dueDay;
    return DateTime(month.year, month.month, day);
  }

  /// The next due date on or after today, rolling into next month.
  DateTime nextDueDate(DateTime now) {
    final today = dateOnly(now);
    final thisMonth = dueDateInMonth(today);
    if (!thisMonth.isBefore(today)) return thisMonth;
    return dueDateInMonth(DateTime(today.year, today.month + 1, 1));
  }

  bool isDueSoon(DateTime now) {
    if (paidThisMonth) return false;
    final days = dueDateInMonth(now).difference(dateOnly(now)).inDays;
    return days >= 0 && days <= 3;
  }

  bool isOverdue(DateTime now) {
    if (paidThisMonth) return false;
    return dueDateInMonth(now).isBefore(dateOnly(now));
  }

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
    bool clearLastPaidAt = false,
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
      lastPaidAt: clearLastPaidAt ? null : (lastPaidAt ?? this.lastPaidAt),
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }
}
