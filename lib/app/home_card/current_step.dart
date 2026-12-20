import '../../mini_apps/first_step/data/first_step_repository.dart';

/// The step the user is on right now in First Step, or null when there is
/// no task in progress or every step is already done.
String? currentStep(FirstStepSnapshot snapshot) {
  if (!snapshot.started) return null;
  if (snapshot.index < 0 || snapshot.index >= snapshot.steps.length) return null;
  final step = snapshot.steps[snapshot.index].trim();
  return step.isEmpty ? null : step;
}

/// The task name for the step in progress, or null when there is none.
String? currentTask(FirstStepSnapshot snapshot) {
  if (currentStep(snapshot) == null) return null;
  final task = snapshot.task.trim();
  return task.isEmpty ? null : task;
}
