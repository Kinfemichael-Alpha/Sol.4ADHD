enum MoveExercise { pushUp, squat, plank }

enum MoveGoalUnit { count, minutes }

enum MoveSessionStatus { idle, running, finished }

extension MoveExerciseText on MoveExercise {
  String get label {
    switch (this) {
      case MoveExercise.pushUp:
        return 'Push-up';
      case MoveExercise.squat:
        return 'Squat';
      case MoveExercise.plank:
        return 'Plank';
    }
  }

  String get handoffPayload {
    switch (this) {
      case MoveExercise.pushUp:
        return 'push-up';
      case MoveExercise.squat:
        return 'squat';
      case MoveExercise.plank:
        return 'plank';
    }
  }
}

class MoveSession {
  const MoveSession({
    this.exercise = MoveExercise.pushUp,
    this.unit = MoveGoalUnit.count,
    this.goal = 10,
    this.status = MoveSessionStatus.idle,
  });

  final MoveExercise exercise;
  final MoveGoalUnit unit;
  final int goal;
  final MoveSessionStatus status;

  MoveSession copyWith({
    MoveExercise? exercise,
    MoveGoalUnit? unit,
    int? goal,
    MoveSessionStatus? status,
  }) {
    return MoveSession(
      exercise: exercise ?? this.exercise,
      unit: unit ?? this.unit,
      goal: goal ?? this.goal,
      status: status ?? this.status,
    );
  }
}
