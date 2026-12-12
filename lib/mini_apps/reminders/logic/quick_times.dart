class QuickTime {
  const QuickTime(this.label, this.resolve);

  final String label;
  final DateTime Function(DateTime now) resolve;
}

DateTime _atHour(DateTime now, int hour, {int addDays = 0}) =>
    DateTime(now.year, now.month, now.day + addDays, hour);

final List<QuickTime> quickTimes = [
  QuickTime('In 10 minutes', (now) => now.add(const Duration(minutes: 10))),
  QuickTime('In 1 hour', (now) => now.add(const Duration(hours: 1))),
  QuickTime('This evening', (now) {
    final evening = _atHour(now, 18);
    return evening.isAfter(now) ? evening : _atHour(now, 18, addDays: 1);
  }),
  QuickTime('Tomorrow morning', (now) => _atHour(now, 9, addDays: 1)),
];
