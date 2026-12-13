class QuietHours {
  const QuietHours({required this.startMinutes, required this.endMinutes});

  static const defaultStart = 22 * 60;
  static const defaultEnd = 7 * 60;

  final int startMinutes;
  final int endMinutes;

  bool contains(DateTime t) {
    if (startMinutes == endMinutes) return false;
    final m = t.hour * 60 + t.minute;
    if (startMinutes < endMinutes) return m >= startMinutes && m < endMinutes;
    return m >= startMinutes || m < endMinutes;
  }

  DateTime deferIfQuiet(DateTime t) {
    if (!contains(t)) return t;
    var end = DateTime(t.year, t.month, t.day, endMinutes ~/ 60, endMinutes % 60);
    if (!end.isAfter(t)) end = end.add(const Duration(days: 1));
    return end;
  }
}
