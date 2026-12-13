import 'package:flutter/foundation.dart';

import '../../../core/ids/unique_id.dart';
import '../data/reminder.dart';
import '../data/reminder_repository.dart';
import '../data/reminder_scheduler.dart';
import 'escalation_plan.dart';
import 'reminder_actions.dart';

class RemindersController extends ChangeNotifier {
  RemindersController(this._repository, this._scheduler, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final ReminderRepository _repository;
  final ReminderScheduler _scheduler;
  final DateTime Function() _clock;

  List<Reminder> _items = const [];
  bool _permitted = true;
  int _idSeq = 0;

  bool get permitted => _permitted;

  List<Reminder> get upcoming =>
      ([..._items.where((r) => !r.done)]..sort((a, b) => a.due.compareTo(b.due)));

  Future<void> load() async {
    _items = await _repository.load();
    _permitted = await _scheduler.permissionsGranted();
    notifyListeners();
  }

  Future<void> requestPermissions() async {
    _permitted = await _scheduler.requestPermissions();
    notifyListeners();
  }

  Future<void> add(String text, DateTime due) async {
    final clean = text.trim();
    final now = _clock();
    if (clean.isEmpty || clean.length > 200 || !due.isAfter(now)) return;
    final reminder = Reminder(
      id: nextUniqueId(now, _idSeq++, _items.map((r) => r.id)),
      text: clean,
      due: due,
    );
    _items = [..._items, reminder];
    await _repository.save(_items);
    await _scheduler.schedule(reminder, buildPings(reminder, now));
    notifyListeners();
  }

  Future<void> act(int id, String action) async {
    _items = await applyAction(
      repository: _repository,
      scheduler: _scheduler,
      id: id,
      action: action,
      now: _clock(),
    );
    notifyListeners();
  }

  Future<void> remove(int id) async {
    await _scheduler.cancel(id);
    _items = _items.where((r) => r.id != id).toList();
    await _repository.save(_items);
    notifyListeners();
  }
}
