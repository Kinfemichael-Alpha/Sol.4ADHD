/// One tickable moment on the "Work together" timeline.
class WorkCheckpoint {
  const WorkCheckpoint(this.minute, this.label);

  final int minute;
  final String label;
}

const workCheckpointStep = 5;

/// Checkpoints every 5 minutes up to [lengthMinutes].
/// The last one is "Done"; the one before it is "Almost there"; the first
/// one at or after half time is "Halfway"; the others ask "Still on it?".
List<WorkCheckpoint> workCheckpoints(int lengthMinutes) {
  if (lengthMinutes < workCheckpointStep) return const [];
  final halfway = ((lengthMinutes / 2 / workCheckpointStep).ceil()) *
      workCheckpointStep;
  final result = <WorkCheckpoint>[];
  for (var minute = workCheckpointStep;
      minute <= lengthMinutes;
      minute += workCheckpointStep) {
    final String label;
    if (minute + workCheckpointStep > lengthMinutes) {
      label = 'Done';
    } else if (minute + 2 * workCheckpointStep > lengthMinutes) {
      label = 'Almost there';
    } else if (minute == halfway) {
      label = 'Halfway';
    } else {
      label = 'Still on it?';
    }
    result.add(WorkCheckpoint(minute, label));
  }
  return result;
}
