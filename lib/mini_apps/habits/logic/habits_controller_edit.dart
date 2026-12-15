part of 'habits_controller.dart';

extension HabitsControllerQueries on HabitsController {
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
