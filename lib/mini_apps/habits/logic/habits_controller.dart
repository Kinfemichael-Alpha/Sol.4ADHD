import 'package:flutter/foundation.dart';

import '../data/habit.dart';
import '../data/habit_log_entry.dart';
import '../data/habit_repository.dart';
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

  Future<void> markDone(int habitId, {DateTime? date}) async =>
      _record(habitId, _date(date ?? _clock()), 'done');
  Future<void> markTiny(int habitId, {DateTime? date}) async =>
      _record(habitId, _date(date ?? _clock()), 'tiny');

  Future<void> _record(int habitId, DateTime day, String status) async {
    _log = [
      for (final e in _log)
        if (!(e.habitId == habitId && _sameDay(e.date, day))) e,
      HabitLogEntry(habitId: habitId, date: day, status: status),
    ];
    await _repository.saveLog(_log);
    notifyListeners();
  }

  Future<bool> useFreeze(int habitId, {DateTime? date}) async {
    final day = _date(date ?? _clock());
    if (_freezeUsedThisWeek(habitId, day) || _isActive(habitId, day)) {
      return false;
    }
    _log = [..._log, HabitLogEntry(habitId: habitId, date: day, status: 'freeze')];
    await _repository.saveLog(_log);
    notifyListeners();
    return true;
  }

  bool canFreeze(int habitId, {DateTime? date}) {
    final day = _date(date ?? _clock());
    return !_freezeUsedThisWeek(habitId, day) && !_isActive(habitId, day);
  }

  int streak(int habitId, {DateTime? today}) {
    final end = _date(today ?? _clock());
    final active = _activeDays(habitId);
    DateTime cursor =
        active.contains(end) ? end : end.subtract(const Duration(days: 1));
    var count = 0;
    while (active.contains(cursor)) {
      count += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }

  int bestStreak(int habitId) => bestStreakFrom(_activeDays(habitId));

  List<DateTime> weekDays({DateTime? today}) {
    final end = _date(today ?? _clock());
    return [for (var i = 6; i >= 0; i--) end.subtract(Duration(days: i))];
  }

  List<bool> weekView(int habitId, {DateTime? today}) {
    final active = _activeDays(habitId);
    return weekDays(today: today).map((d) => active.contains(d)).toList();
  }

  Set<DateTime> _activeDays(int habitId) => {
        for (final e in _log)
          if (e.habitId == habitId &&
              (e.status == 'done' ||
                  e.status == 'tiny' ||
                  e.status == 'freeze'))
            _date(e.date),
      };

  bool _isActive(int habitId, DateTime day) =>
      _activeDays(habitId).contains(day);

  bool _freezeUsedThisWeek(int habitId, DateTime day) {
    final weekStart = day.subtract(Duration(days: day.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 7));
    return _log.any((e) =>
        e.habitId == habitId &&
        e.status == 'freeze' &&
        !e.date.isBefore(weekStart) &&
        e.date.isBefore(weekEnd));
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  DateTime _date(DateTime d) => DateTime(d.year, d.month, d.day);
}