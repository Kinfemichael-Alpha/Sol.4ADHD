import 'package:flutter/foundation.dart';

import '../data/habit.dart';
import '../data/habit_log_entry.dart';
import '../data/habit_repository.dart';
import 'best_streak.dart';
import 'habit_edit.dart';
import 'habit_log_rules.dart';
import 'rest_day_rules.dart';
import 'streak_stats.dart';

part 'habits_controller_edit.dart';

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
    await _saveBest(withBestFromLog(_habits, _log));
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
    await _saveBest(withExactBest(_habits, _log, undo.habitId));
    notifyListeners();
  }

  Future<void> _record(int habitId, DateTime day, String status) async {
    _log = replaceDay(_log, habitId, day,
        HabitLogEntry(habitId: habitId, date: day, status: status));
    await _repository.saveLog(_log);
    await _saveBest(withExactBest(_habits, _log, habitId));
    notifyListeners();
  }

  Future<bool> useFreeze(int habitId, {DateTime? date}) async {
    final day = dayOf(date ?? _clock());
    if (!canFreeze(habitId, date: day)) return false;
    _log = [..._log, HabitLogEntry(habitId: habitId, date: day, status: 'freeze')];
    await _repository.saveLog(_log);
    await _saveBest(withExactBest(_habits, _log, habitId));
    notifyListeners();
    return true;
  }

  Future<bool> rename(int habitId, String name, {String? tiny}) async {
    final clean = cleanHabitName(name);
    if (clean == null) return false;
    _habits = renameIn(_habits, habitId, clean, tiny: tiny);
    await _repository.saveItems(_habits);
    notifyListeners();
    return true;
  }

  Future<HabitDeleteUndo?> delete(int habitId) async {
    final r = deleteHabit(_habits, _log, habitId);
    if (r == null) return null;
    _habits = r.habits;
    _log = r.log;
    await _repository.saveItems(_habits);
    await _repository.saveLog(_log);
    notifyListeners();
    return r.undo;
  }

  Future<void> restoreDeleted(HabitDeleteUndo undo) async {
    final r = restoreHabit(_habits, _log, undo);
    if (identical(r.habits, _habits)) return;
    _habits = r.habits;
    _log = r.log;
    await _repository.saveItems(_habits);
    await _repository.saveLog(_log);
    notifyListeners();
  }

  Future<void> _saveBest(List<Habit> next) async {
    if (identical(next, _habits)) return;
    _habits = next;
    await _repository.saveItems(_habits);
  }
}
