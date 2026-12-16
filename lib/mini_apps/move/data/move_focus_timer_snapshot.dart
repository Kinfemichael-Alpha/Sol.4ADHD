class MoveFocusTimerSnapshot {
  const MoveFocusTimerSnapshot({
    required this.startedAt,
    required this.minutes,
    required this.task,
  });

  final DateTime startedAt;
  final int minutes;
  final String task;
}
