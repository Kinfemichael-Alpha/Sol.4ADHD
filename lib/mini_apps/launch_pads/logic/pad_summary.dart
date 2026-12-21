/// Calm progress line for one pad.
String padSummary(int done, int total) {
  if (total == 0) return 'Add the first thing';
  if (done == total) return 'All set. Go.';
  return '$done of $total ready';
}
