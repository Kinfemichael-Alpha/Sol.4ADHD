import '../data/observation.dart';

int medianOf(List<int> values) {
  if (values.isEmpty) return 0;
  final sorted = [...values]..sort();
  return sorted[sorted.length ~/ 2];
}

double averageOf(List<int> values) => values.isEmpty
    ? 0
    : values.reduce((a, b) => a + b) / values.length;

String clockOf(int totalMinutes) {
  final minutes = ((totalMinutes % 1440) + 1440) % 1440;
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

class TaskStats {
  const TaskStats({
    required this.task,
    required this.samples,
    required this.medianMinutes,
    required this.bestHour,
    required this.averageSnoozes,
    required this.bufferMinutes,
    required this.suggestedMinutes,
    required this.suggestedAtMinutes,
  });

  final String task;
  final int samples;
  final int medianMinutes;
  final int bestHour;
  final double averageSnoozes;
  final int bufferMinutes;
  final int suggestedMinutes;
  final int suggestedAtMinutes;

  String get finishAt => clockOf(bestHour * 60 + 30);

  String get explanation =>
      'Suggested because "$task" usually takes $medianMinutes min '
      'and you finish around $finishAt.';

  String get suggestionLine =>
      'Try ${clockOf(suggestedAtMinutes)} · allow $suggestedMinutes min';

  String get handoffText =>
      '${_sentenceCase(task)} (try ${clockOf(suggestedAtMinutes)}, allow $suggestedMinutes min)';
}

List<TaskStats> buildStats(List<Observation> items) {
  final groups = <String, List<Observation>>{};
  for (final item in items) {
    groups.putIfAbsent(item.task.trim().toLowerCase(), () => []).add(item);
  }
  final stats = <TaskStats>[];
  for (final group in groups.values) {
    final minutes = [for (final o in group) o.minutes];
    final hours = [for (final o in group) o.hour];
    final median = medianOf(minutes);
    var buffer = (median * 0.25).ceil();
    if (buffer < 2) buffer = 2;
    if (buffer > 60) buffer = 60;
    final allowed = median + buffer;
    stats.add(TaskStats(
      task: group.last.task.trim(),
      samples: group.length,
      medianMinutes: median,
      bestHour: medianOf(hours),
      averageSnoozes: averageOf([for (final o in group) o.snoozes]),
      bufferMinutes: buffer,
      suggestedMinutes: allowed,
      suggestedAtMinutes: medianOf(hours) * 60 + 30 - allowed,
    ));
  }
  stats.sort((a, b) => b.samples.compareTo(a.samples));
  return stats;
}

String _sentenceCase(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1).toLowerCase();
