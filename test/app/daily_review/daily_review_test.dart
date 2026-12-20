import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/daily_review/daily_review.dart';
import 'package:solnest/mini_apps/wins/data/win.dart';

void main() {
  final today = DateTime(2026, 12, 20, 15);

  test('only today wins are shown, newest first', () {
    final review = summarizeDay(
      wins: [
        Win(id: 1, text: 'Older today', day: DateTime(2026, 12, 20, 8)),
        Win(id: 2, text: 'Newest', day: DateTime(2026, 12, 20, 14)),
        Win(id: 3, text: 'Yesterday', day: DateTime(2026, 12, 19)),
      ],
      nextStep: '  Open the doc  ',
      today: today,
    );
    expect(review.wins, ['Newest', 'Older today']);
    expect(review.nextStep, 'Open the doc');
    expect(review.headline, '2 things got done today.');
  });

  test('empty day has neutral copy and no next step', () {
    final review = summarizeDay(
      wins: const [Win(id: 1, text: 'Old', day: DateTime(2026, 12, 1))],
      nextStep: '   ',
      today: today,
    );
    expect(review.wins, isEmpty);
    expect(review.nextStep, isNull);
    expect(review.headline, contains('One small step is enough'));
    expect(review.headline, isNot(contains('missed')));
  });

  test('single win is phrased in singular and list is capped', () {
    final single = summarizeDay(
      wins: [Win(id: 1, text: 'One', day: today)],
      nextStep: null,
      today: today,
    );
    expect(single.headline, '1 thing got done today.');
    final many = summarizeDay(
      wins: [
        for (var i = 0; i < 12; i++)
          Win(id: i, text: 'Win $i', day: DateTime(2026, 12, 20, 8, i)),
      ],
      nextStep: null,
      today: today,
    );
    expect(many.wins.length, maxDailyWins);
  });
}
