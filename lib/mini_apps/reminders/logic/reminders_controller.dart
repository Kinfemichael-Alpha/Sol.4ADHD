import 'package:flutter/foundation.dart';

import '../data/reminder.dart';
import '../data/reminder_repository.dart';
import '../data/reminder_scheduler.dart';
import 'escalation_plan.dart';
import 'reminder_actions.dart';
import 'reminder_tone.dart';

class RemindersController extends ChangeNotifier {
  RemindersController(this._repository, this._scheduler, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final ReminderRepository _repository;
  final ReminderScheduler _scheduler;
  final DateTime Function() _clock;

  List<Reminder> _items = const [];
  bool _permitted = true;
  ReminderTone _tone = ReminderTone.gentle;

  ReminderTone get tone => _tone;

  bool get permitted => _permitted;

  List<Reminder> get upcoming =>
      ([..._items.where((r) => !r.done)]..sort((a, b) => a.due.compareTo(b.due)));

  Future<void> load() async {
    _items = await _repository.load();
    _tone = await _repository.loadTone();
    _permitted = await _scheduler.permissionsGranted();
    notifyListeners();
  }

  Future<void> requestPermissions() async {
    _permitted = await _scheduler.requestPermissions();
    notifyListeners();
  }

  Future<void> add(String text, DateTime due) async {
    final clean = text.trim();
    if (clean.isEmpty) return;
    final now = _clock();
    final reminder = Reminder(
      id: _nextId(),
      text: clean,
      due: due,
    );
    _items = [..._items, reminder];
    await _repository.save(_items);
    await _scheduler.schedule(reminder, buildPings(reminder, now, tone: _tone));
    notifyListeners();
  }

  Future<Reminder?> act(int id, String action) async {
    final before = _find(id);
    _items = await applyAction(
      repository: _repository,
      scheduler: _scheduler,
      id: id,
      action: action,
      now: _clock(),
      tone: _tone,
    );
    notifyListeners();
    return before;
  }

  Future<Reminder?> remove(int id) async {
    final removed = _find(id);
    await _scheduler.cancel(id);
    _items = _items.where((r) => r.id != id).toList();
    await _repository.save(_items);
    notifyListeners();
    return removed;
  }

  Future<void> restore(Reminder before) async {
    final exists = _items.any((r) => r.id == before.id);
    _items = exists
        ? [for (final r in _items) r.id == before.id ? before : r]
        : [..._items, before];
    await _repository.save(_items);
    await _scheduler.cancel(before.id);
    if (!before.done) await _scheduler.schedule(before, buildPings(before, _clock(), tone: _tone));
    notifyListeners();
  }

  Future<void> edit(int id, {required String text, required DateTime due}) async {
    final current = _find(id);
    final clean = text.trim();
    if (current == null || clean.isEmpty) return;
    final next = current.copyWith(text: clean, due: due);
    _items = [for (final r in _items) r.id == id ? next : r];
    await _repository.save(_items);
    await _scheduler.cancel(id);
    if (!next.done) await _scheduler.schedule(next, buildPings(next, _clock(), tone: _tone));
    notifyListeners();
  }

  int _nextId() => _items.fold(0, (max, r) => r.id > max ? r.id : max) + 1;

  Future<void> setTone(ReminderTone tone) async {
    _tone = tone;
    await _repository.saveTone(tone);
    for (final r in upcoming) {
      await _scheduler.cancel(r.id);
      await _scheduler.schedule(r, buildPings(r, _clock(), tone: tone));
    }
    notifyListeners();
  }

  Reminder? _find(int id) {
    for (final r in _items) {
      if (r.id == id) return r;
    }
    return null;
  }
}
