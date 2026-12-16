part of 'habits_controller.dart';

extension HabitsControllerQueries on HabitsController {
  /// Marks the target empty day as a rest day. Returns false when not allowed.
  Future<bool> takeRest(int habitId, {DateTime? date}) async {
    final day = dayOf(date ?? _clock());
    if (!canRestOn(_log, habitId, day)) return false;
    await _record(habitId, day, restStatus);
    return true;
  }

  bool canTakeRest(int habitId) =>
      nextRestDay(_log, habitId, _clock()) != null;

  bool isRest(int habitId, DateTime day) =>
      restDaysFor(_log, habitId).contains(dayOf(day));

  bool canFreeze(int habitId, {DateTime? date}) =>
      canFreezeOn(_log, habitId, dayOf(date ?? _clock()));

  bool isActive(int habitId, DateTime day) =>
      activeDaysFor(_log, habitId).contains(dayOf(day));

  int streak(int habitId, {DateTime? today}) =>
      streakEndingOn(activeDaysFor(_log, habitId), dayOf(today ?? _clock()));

  int bestStreak(int habitId) => storedBest(_habits, habitId);

  List<DateTime> weekDays({DateTime? today}) =>
      lastWeekDays(dayOf(today ?? _clock()));

  List<bool> weekView(int habitId, {DateTime? today}) =>
      weekViewFor(_log, habitId, weekDays(today: today));
}
