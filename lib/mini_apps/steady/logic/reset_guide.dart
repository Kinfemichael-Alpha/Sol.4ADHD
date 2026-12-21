const resetSeconds = 60;

String resetCue(int remaining) {
  if (remaining <= 0) return 'Done. Pick one tiny action.';
  final elapsed = resetSeconds - remaining;
  if (elapsed < 20) return 'Breathe in...';
  if (elapsed < 40) return 'Breathe out...';
  return 'Notice your feet on the floor.';
}

String clockText(int remaining) {
  final s = remaining.toString().padLeft(2, '0');
  return '0:$s';
}
