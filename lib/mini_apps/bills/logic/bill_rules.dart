import '../data/bill.dart';

enum BillState { overdue, dueSoon, dueToday, later, paid }

extension BillStateX on BillState {
  String get label => switch (this) {
        BillState.overdue => 'Overdue',
        BillState.dueSoon => 'Due soon',
        BillState.dueToday => 'Due today',
        BillState.later => 'Later',
        BillState.paid => 'Paid',
      };
}

BillState billState(Bill bill, DateTime now) {
  if (bill.paid) return BillState.paid;
  final today = DateTime(now.year, now.month, now.day);
  final due = DateTime(bill.due.year, bill.due.month, bill.due.day);
  final days = due.difference(today).inDays;
  if (days < 0) return BillState.overdue;
  if (days == 0) return BillState.dueToday;
  if (days <= bill.reminderDays) return BillState.dueSoon;
  return BillState.later;
}

int daysUntil(Bill bill, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final due = DateTime(bill.due.year, bill.due.month, bill.due.day);
  return due.difference(today).inDays;
}

List<Bill> sortedBills(List<Bill> bills) {
  final open = bills.where((b) => !b.paid).toList()..sort((a, b) => a.due.compareTo(b.due));
  final paid = bills.where((b) => b.paid).toList()..sort((a, b) => b.due.compareTo(a.due));
  return [...open, ...paid];
}

int totalOpenCount(List<Bill> bills) => bills.where((b) => !b.paid).length;
