import 'dart:async';

import 'package:flutter/foundation.dart';

import 'decision_rules.dart';

/// One 60-second window per choice. No account, no history beyond the choice.
class DecisionTimer extends ChangeNotifier {
  DecisionTimer({this.onExpired});

  final VoidCallback? onExpired;

  Timer? _ticker;
  int _seconds = pickSeconds;

  int get seconds => _seconds;
  bool get expired => _seconds == 0;

  void start() {
    _ticker?.cancel();
    _seconds = pickSeconds;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
    notifyListeners();
  }

  void pause() {
    _ticker?.cancel();
    _ticker = null;
  }

  void resume() {
    if (expired || _ticker != null) return;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void stop() {
    pause();
    notifyListeners();
  }

  void tick() {
    if (_seconds > 1) {
      _seconds--;
      notifyListeners();
      return;
    }
    pause();
    _seconds = 0;
    onExpired?.call();
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
