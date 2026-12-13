/// Returns the longest run of consecutive active days.
///
/// Active days can include done, tiny and freeze entries. Duplicate days
/// are ignored, and the result is 0 when there are no active days.
int bestStreakFrom(Iterable<DateTime> activeDays) {
  final days = activeDays.toSet().toList()..sort();
  var best = 0;
  var run = 0;
  DateTime? previous;
  for (final day in days) {
    run = previous != null && day.difference(previous).inDays == 1 ? run + 1 : 1;
    if (run > best) best = run;
    previous = day;
  }
  return best;
}
