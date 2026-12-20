import '../../mini_apps/wins/data/win.dart';

const maxDailyWins = 8;

class DailyReview {
  const DailyReview({required this.wins, required this.nextStep});

  final List<String> wins;
  final String? nextStep;

  String get headline {
    if (wins.isEmpty) return 'Nothing logged today yet. One small step is enough.';
    return '${wins.length} ${wins.length == 1 ? 'thing' : 'things'} got done today.';
  }
}

/// Facts only: today's dated wins and one small step for tomorrow.
/// No streak loss, no comparison, no judgment.
DailyReview summarizeDay({
  required List<Win> wins,
  required String? nextStep,
  required DateTime today,
}) {
  final day = Win.dateOnly(today);
  final logged = wins
      .where((w) => Win.dateOnly(w.day) == day)
      .map((w) => w.text)
      .toList()
      .reversed
      .take(maxDailyWins)
      .toList();
  final step = nextStep?.trim() ?? '';
  return DailyReview(
    wins: logged,
    nextStep: step.isEmpty ? null : step,
  );
}
