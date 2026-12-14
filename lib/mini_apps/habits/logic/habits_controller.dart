import 'package:flutter/foundation.dart';

import '../data/habit.dart';
import '../data/habit_log_entry.dart';
import '../data/habit_repository.dart';
import 'habit_log_rules.dart';
import 'streak_stats.dart';

class HabitsController extends ChangeNotifier {
  HabitsController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final HabitRepository _repository;
  final DateTime Function() _clock;

  List<Habit> _habits = const [];
  List<HabitLogEntry> _log = const [];

  List<Habit> get habits => _habits;
  List<HabitLogEntry> get log => _log;

  Future<void> load() async {
    _habits = await _repository.loadItems();
    _log = await _repository.loadLog();
    notifyListeners();
  }

  Future<void> add(String name, {String tiny = ''}) async {
    final clean = name.trim();
    if (clean.isEmpty) return;
    final habit = Habit(id: _newId(), name: clean, tiny: tiny.trim());
    _habits = [..._habits, habit];
    await _repository.saveItems(_habits);
    notifyListeners();
  }

  int _newId() => (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;

  /// Marks the habit done for the day.
  ///
  /// Returns the undo token, or null when the day was already done.
  Future<DoneUndo?> markDone(int habitId, {DateTime? date}) async {
    final day = dayOf(date ?? _clock());
    final previous = entryFor(_log, habitId, day);
    if (previous?.status == 'done') return null;
    await _record(habitId, day, 'done');
    return DoneUndo(habitId: habitId, day: day, previous: previous);
  }

  Future<void> markTiny(int habitId, {DateTime? date}) async =>
      _record(habitId, dayOf(date ?? _clock()), 'tiny');

  /// Puts the state from before [markDone] back and saves it.
  Future<void> restore(DoneUndo undo) async {
    _log = replaceDay(_log, undo.habitId, undo.day, undo.previous);
    await _repository.saveLog(_log);
    notifyListeners();
  }

  Future<void> _record(int habitId, DateTime day, String status) async {
    _log = replaceDay(
      _log,
      habitId,
      day,
      HabitLogEntry(habitId: habitId, date: day, status: status),
    );
    await _repository.saveLog(_log);
    notifyListeners();
  }

  Future<bool> useFreeze(int habitId, {DateTime? date}) async {
    final day = dayOf(date ?? _clock());
    if (freezeUsedInWeekOf(_log, habitId, day) || isActive(habitId, day)) {
      return false;
    }
    _log = [
      ..._log,
      HabitLogEntry(habitId: habitId, date: day, status: 'freeze'),
    ];
    await _repository.saveLog(_log);
    notifyListeners();
    return true;
  }

  bool canFreeze(int habitId, {DateTime? date}) {
    final day = dayOf(date ?? _clock());
    return !freezeUsedInWeekOf(_log, habitId, day) && !isActive(habitId, day);
  }

  bool isActive(int habitId, DateTime day) =>
      activeDaysFor(_log, habitId).contains(dayOf(day));

  int streak(int habitId, {DateTime? today}) {
    final end = dayOf(today ?? _clock());
    final active = activeDaysFor(_log, habitId);
    DateTime cursor =
        active.contains(end) ? end : end.subtract(const Duration(days: 1));
    var count = 0;
    while (active.contains(cursor)) {
      count += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }

  int bestStreak(int habitId) => bestStreakFrom(activeDaysFor(_log, habitId));

  List<DateTime> weekDays({DateTime? today}) {
    final end = dayOf(today ?? _clock());
    return [for (var i = 6; i >= 0; i--) end.subtract(Duration(days: i))];
  }

  List<bool> weekView(int habitId, {DateTime? today}) {
    final active = activeDaysFor(_log, habitId);
    return weekDays(today: today).map((d) => active.contains(d)).toList();
  }
}
