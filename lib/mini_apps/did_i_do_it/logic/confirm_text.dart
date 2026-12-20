String _clock(DateTime t) {
  final hour = t.hour % 12 == 0 ? 12 : t.hour % 12;
  final minute = t.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${t.hour < 12 ? 'AM' : 'PM'}';
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Calm status line for one check. Never scolds when nothing is confirmed.
String confirmText(DateTime? at, DateTime now) {
  if (at == null) return 'Not confirmed yet';
  if (_sameDay(at, now)) return 'Confirmed today at ${_clock(at)}';
  final yesterday = DateTime(now.year, now.month, now.day - 1);
  if (_sameDay(at, yesterday)) return 'Confirmed yesterday at ${_clock(at)}';
  return 'Not confirmed today';
}
