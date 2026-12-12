import 'package:flutter/foundation.dart';

import '../data/reset_entry.dart';
import '../data/reset_repository.dart';

class ResetController extends ChangeNotifier {
  ResetController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final ResetRepository _repository;
  final DateTime Function() _clock;

  List<ResetEntry> _history = const [];
  int _idSeq = 0;
  String _selectedFeeling = '';
  String _note = '';

  List<ResetEntry> get history => List.unmodifiable(_history);
  String get selectedFeeling => _selectedFeeling;
  String get note => _note;

  static const feelings = [
    'Overwhelmed',
    'Stuck',
    'Frustrated',
    'Tired',
    'Anxious',
    'Disappointed',
  ];

  static const affirmations = [
    'This feeling is temporary.',
    'You\'ve been here before and you got through it.',
    'One small step is enough.',
    'Rest is productive too.',
    'You don\'t have to be perfect.',
    'Asking for help is strength.',
  ];

  Future<void> load() async {
    _history = await _repository.load();
    notifyListeners();
  }

  void selectFeeling(String feeling) {
    _selectedFeeling = feeling;
    notifyListeners();
  }

  void setNote(String value) {
    _note = value.trim();
    notifyListeners();
  }

  Future<void> saveEntry() async {
    if (_selectedFeeling.isEmpty) return;
    final entry = ResetEntry(
      id: _newId(),
      felt: _selectedFeeling,
      timestamp: _clock(),
      note: _note,
    );
    _history = [..._history, entry];
    await _repository.save(_history);
    notifyListeners();
  }

  void resetSelection() {
    _selectedFeeling = '';
    _note = '';
    notifyListeners();
  }

  List<ResetEntry> get recentEntries {
    final sorted = List<ResetEntry>.from(_history);
    sorted.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted.take(5).toList();
  }

  Map<String, int> get feelingCounts {
    final counts = <String, int>{};
    for (final entry in _history) {
      counts[entry.felt] = (counts[entry.felt] ?? 0) + 1;
    }
    return counts;
  }

  String get topFeeling {
    final counts = feelingCounts;
    if (counts.isEmpty) return '';
    String top = '';
    int max = 0;
    counts.forEach((key, value) {
      if (value > max) {
        max = value;
        top = key;
      }
    });
    return top;
  }

  int _newId() {
    final base = (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;
    var id = base + _idSeq++;
    final used = _history.map((e) => e.id).toSet();
    while (used.contains(id)) {
      id++;
    }
    return id;
  }
}
