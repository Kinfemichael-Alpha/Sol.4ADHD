import 'work_together_plan.dart';

/// A steady timeline for working alongside. It is only a timer with
/// optional checkpoints: no score and no penalty for skipping any.
class WorkTogetherSession {
  WorkTogetherSession({required DateTime Function() clock}) : _clock = clock;

  static const lengths = [25, 45];

  final DateTime Function() _clock;
  DateTime? _startedAt;
  int lengthMinutes = 25;
  String task = '';

  bool get running => _startedAt != null;

  int get elapsedSeconds {
    final start = _startedAt;
    if (start == null) return 0;
    final seconds = _clock().difference(start).inSeconds;
    final limit = lengthMinutes * 60;
    if (seconds < 0) return 0;
    return seconds > limit ? limit : seconds;
  }

  int get remainingSeconds =>
      running ? lengthMinutes * 60 - elapsedSeconds : 0;

  bool get finished => running && remainingSeconds == 0;

  String get clockText {
    final seconds = remainingSeconds;
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  List<WorkCheckpoint> get checkpoints => workCheckpoints(lengthMinutes);

  bool isReached(WorkCheckpoint checkpoint) =>
      running && elapsedSeconds >= checkpoint.minute * 60;

  void start({required int minutes, String task = ''}) {
    if (running || !lengths.contains(minutes)) return;
    lengthMinutes = minutes;
    final trimmed = task.trim();
    this.task = trimmed.length > 100 ? trimmed.substring(0, 100) : trimmed;
    _startedAt = _clock();
  }

  void stop() {
    _startedAt = null;
    task = '';
  }
}
