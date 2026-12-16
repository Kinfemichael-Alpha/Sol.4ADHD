class MovePlankTimerSnapshot {
  const MovePlankTimerSnapshot({
    required this.startedAt,
    required this.goalMinutes,
    this.backgroundedAt,
  });

  final DateTime startedAt;
  final int goalMinutes;
  final DateTime? backgroundedAt;
}
