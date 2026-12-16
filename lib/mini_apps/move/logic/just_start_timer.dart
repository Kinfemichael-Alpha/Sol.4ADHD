enum JustStartPhase { idle, running, complete, stopped }

class JustStartTimer {
  JustStartTimer({required DateTime Function() clock}) : _clock = clock;

  static const step = Duration(minutes: 2);

  final DateTime Function() _clock;
  DateTime? _deadline;
  JustStartPhase phase = JustStartPhase.idle;
  String task = '';

  int get remainingSeconds {
    if (phase != JustStartPhase.running || _deadline == null) return 0;
    final seconds = _deadline!.difference(_clock()).inSeconds;
    return seconds > 0 ? seconds : 0;
  }

  String get clockText {
    final seconds = remainingSeconds;
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  void start({String task = ''}) {
    if (phase != JustStartPhase.idle) return;
    final trimmed = task.trim();
    this.task = trimmed.length > 100 ? trimmed.substring(0, 100) : trimmed;
    _deadline = _clock().add(step);
    phase = JustStartPhase.running;
  }

  void refresh() {
    if (phase == JustStartPhase.running && remainingSeconds == 0) {
      phase = JustStartPhase.complete;
    }
  }

  void keepGoing() {
    refresh();
    if (phase != JustStartPhase.complete || _deadline == null) return;
    _deadline = _clock().add(step);
    phase = JustStartPhase.running;
  }

  void stop() {
    if (phase == JustStartPhase.idle ||
        phase == JustStartPhase.running ||
        phase == JustStartPhase.complete) {
      phase = JustStartPhase.stopped;
      _deadline = null;
    }
  }
}
