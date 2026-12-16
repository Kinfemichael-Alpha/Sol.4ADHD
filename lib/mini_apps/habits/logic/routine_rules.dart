import '../data/routine.dart';
import '../data/routine_step.dart';

const routineNameMax = 40;
const stepTextMax = 60;
const maxRoutineSteps = 12;

String? cleanRoutineName(String raw) {
  final text = raw.trim();
  if (text.isEmpty || text.length > routineNameMax) return null;
  return text;
}

String? cleanStepText(String raw) {
  final text = raw.trim();
  if (text.isEmpty || text.length > stepTextMax) return null;
  return text;
}

bool canAddStep(Routine routine) => routine.steps.length < maxRoutineSteps;

/// Returns a routine with the new step at the end, or null when it cannot add.
Routine? withAddedStep(Routine routine, RoutineStep step) {
  if (!canAddStep(routine) || cleanStepText(step.text) == null) return null;
  return routine.copyWith(steps: [...routine.steps, step]);
}

/// Moves the step at [from] to [to]. Returns the same routine when out of range.
Routine moveStepTo(Routine routine, int from, int to) {
  if (from < 0 || from >= routine.steps.length) return routine;
  if (to < 0 || to >= routine.steps.length || to == from) return routine;
  final steps = [...routine.steps];
  final step = steps.removeAt(from);
  steps.insert(to, step);
  return routine.copyWith(steps: steps);
}

Routine withoutStep(Routine routine, int stepId) {
  final steps = [for (final s in routine.steps) if (s.id != stepId) s];
  if (steps.length == routine.steps.length) return routine;
  return routine.copyWith(steps: steps);
}

Set<int> toggledTick(Set<int> ticks, int stepId) {
  final next = {...ticks};
  if (!next.remove(stepId)) next.add(stepId);
  return next;
}

bool isRoutineDone(Routine routine, Set<int> ticks) =>
    routine.steps.isNotEmpty &&
    routine.steps.every((s) => ticks.contains(s.id));
