import 'package:flutter/foundation.dart';

import '../data/first_step_repository.dart';
import 'step_templates.dart';

enum FirstStepPhase { askTask, planSteps, doing, finished }

class FirstStepController extends ChangeNotifier {
  FirstStepController(this._repository);

  final FirstStepRepository _repository;

  String _task = '';
  List<String> _steps = const [];
  int _index = 0;
  bool _started = false;

  String get task => _task;
  List<String> get steps => _steps;
  int get index => _index;
  String get currentStep => _index < _steps.length ? _steps[_index] : '';

  FirstStepPhase get phase {
    if (_task.isEmpty) return FirstStepPhase.askTask;
    if (!_started) return FirstStepPhase.planSteps;
    return _index >= _steps.length ? FirstStepPhase.finished : FirstStepPhase.doing;
  }

  Future<void> load() async {
    final pending = await _repository.takePendingTask();
    if (pending != null) await setTask(pending);
    final snapshot = await _repository.load();
    _task = snapshot.task;
    _steps = snapshot.steps;
    _index = snapshot.index;
    _started = snapshot.started;
    notifyListeners();
  }

  Future<void> setTask(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return;
    _task = clean;
    _steps = const [];
    _index = 0;
    _started = false;
    await _commit();
  }

  Future<void> addStep(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return;
    _steps = [..._steps, clean];
    await _commit();
  }

  Future<void> suggestSteps() async {
    if (_task.isEmpty || _steps.isNotEmpty) return;
    _steps = suggestStepsFor(_task);
    await _commit();
  }

  Future<void> removeStep(int position) async {
    if (position < 0 || position >= _steps.length) return;
    _steps = [..._steps]..removeAt(position);
    await _commit();
  }

  Future<void> begin() async {
    if (_steps.isEmpty) return;
    _started = true;
    _index = 0;
    await _commit();
  }

  Future<void> done() async {
    if (phase != FirstStepPhase.doing) return;
    _index += 1;
    await _commit();
  }

  Future<void> shrink(String smaller) async {
    final clean = smaller.trim();
    if (phase != FirstStepPhase.doing || clean.isEmpty) return;
    _steps = [..._steps]..insert(_index, clean);
    await _commit();
  }

  Future<void> startOver() async {
    _task = '';
    _steps = const [];
    _index = 0;
    _started = false;
    await _commit();
  }

  Future<void> _commit() async {
    await _repository.save(
      FirstStepSnapshot(task: _task, steps: _steps, index: _index, started: _started),
    );
    notifyListeners();
  }
}
