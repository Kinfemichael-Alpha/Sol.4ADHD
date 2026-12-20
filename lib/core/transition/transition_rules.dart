String? wrapUpNotice(int remainingSeconds) => switch (remainingSeconds) {
      300 => 'Wrap up in 5 minutes.',
      120 => 'Wrap up in 2 minutes.',
      _ => null,
    };

String nextActionLine(String? step) {
  final clean = step?.trim() ?? '';
  if (clean.isEmpty) return 'Timer done. Pick one tiny step next.';
  return 'Timer done. Next tiny step: $clean';
}

String reentryLine(String title, String step) {
  final task = title.trim();
  final next = step.trim();
  if (next.isEmpty) return 'You were doing $task. Pick up where you like.';
  return 'You were doing $task. Next tiny step is $next.';
}
