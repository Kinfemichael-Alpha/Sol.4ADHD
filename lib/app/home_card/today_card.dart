import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../daily_review/daily_review_screen.dart';
import '../transition/transition_card.dart';
import 'daily_review_card.dart';
import 'just_start_card.dart';
import 'small_step_card.dart';
import 'today_wins_line.dart';

/// Home's quiet facts strip: today's wins, one small step, daily review.
class TodayCard extends StatelessWidget {
  const TodayCard({
    super.key,
    required this.store,
    required this.showFirstStep,
    required this.onOpenFirstStep,
    required this.readAloud,
    required this.onRead,
  });

  final KeyValueStore store;
  final bool showFirstStep;
  final VoidCallback onOpenFirstStep;
  final bool readAloud;
  final ValueChanged<String> onRead;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TransitionCard(store: store),
        TodayWinsLine(store: store),
        if (showFirstStep)
          SmallStepCard(
            store: store,
            onOpen: onOpenFirstStep,
            readAloud: readAloud,
            onRead: onRead,
          ),
        const SizedBox(height: 12),
        const JustStartCard(),
        const SizedBox(height: 12),
        DailyReviewCard(
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => DailyReviewScreen(store: store)),
          ),
        ),
      ],
    );
  }
}
