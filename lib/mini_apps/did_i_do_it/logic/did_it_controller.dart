import 'package:flutter/foundation.dart';

import '../data/confirm_repository.dart';

class DidItController extends ChangeNotifier {
  DidItController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final ConfirmRepository _repo;
  final DateTime Function() _clock;
  Map<String, DateTime> _last = {};

  DateTime now() => _clock();
  DateTime? lastFor(String id) => _last[id];

  Future<void> load() async {
    _last = await _repo.load();
    notifyListeners();
  }

  Future<void> confirm(String id) async {
    _last = {..._last, id: _clock()};
    notifyListeners();
    await _repo.save(_last);
  }
}
