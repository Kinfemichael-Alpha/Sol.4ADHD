import '../data/bill.dart';

DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

/// Same day next month; a 31st rolls to the last day of a shorter month.
DateTime nextMonth(DateTime due) {
  final lastDay = DateTime(due.year, due.month + 2, 0).day;
  final day = due.day > lastDay ? lastDay : due.day;
  return DateTime(due.year, due.month + 1, day, due.hour, due.minute);
}

/// Calm status line. Overdue is stated plainly, with no scolding.
String billStatus(Bill bill, DateTime now) {
  if (bill.paid) return 'Paid';
  final days = _day(bill.due).difference(_day(now)).inDays;
  if (days == 0) return 'Due today';
  if (days == 1) return 'Due tomorrow';
  if (days > 1) return 'Due in $days days';
  final ago = -days;
  return 'Was due ${ago == 1 ? 'yesterday' : '$ago days ago'}. Paying today is fine.';
}
