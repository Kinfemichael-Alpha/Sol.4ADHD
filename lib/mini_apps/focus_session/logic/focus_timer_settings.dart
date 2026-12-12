class FocusTimerSettings {
  const FocusTimerSettings({
    this.workMinutes = 25,
    this.breakMinutes = 5,
    this.longBreakMinutes = 15,
    this.sessionsBeforeLongBreak = 4,
  });

  final int workMinutes;
  final int breakMinutes;
  final int longBreakMinutes;
  final int sessionsBeforeLongBreak;

  FocusTimerSettings copyWith({
    int? workMinutes,
    int? breakMinutes,
    int? longBreakMinutes,
    int? sessionsBeforeLongBreak,
  }) {
    return FocusTimerSettings(
      workMinutes: workMinutes ?? this.workMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      longBreakMinutes: longBreakMinutes ?? this.longBreakMinutes,
      sessionsBeforeLongBreak:
          sessionsBeforeLongBreak ?? this.sessionsBeforeLongBreak,
    );
  }

  FocusTimerSettings withWork(int minutes) =>
      copyWith(workMinutes: minutes.clamp(5, 120).toInt());

  FocusTimerSettings withBreak(int minutes) =>
      copyWith(breakMinutes: minutes.clamp(1, 60).toInt());

  bool isLongBreak(int completedInCycle) =>
      completedInCycle > 0 &&
      completedInCycle % sessionsBeforeLongBreak == 0;

  int breakLengthFor(int completedInCycle) =>
      isLongBreak(completedInCycle) ? longBreakMinutes : breakMinutes;
}
