import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../home_card/current_step.dart';
import '../../mini_apps/first_step/data/first_step_repository.dart';
import '../../mini_apps/wins/data/win_repository.dart';
import 'daily_review.dart';

class DailyReviewScreen extends StatelessWidget {
  const DailyReviewScreen({
    super.key,
    required this.store,
    this.clock = DateTime.now,
  });

  final KeyValueStore store;
  final DateTime Function() clock;

  Future<DailyReview> _load() async {
    final wins = await WinRepository(store).load();
    final step = await FirstStepRepository(store).load();
    return summarizeDay(
      wins: wins,
      nextStep: currentStep(step),
      today: clock(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Daily review')),
      body: FutureBuilder<DailyReview>(
        future: _load(),
        builder: (context, snapshot) {
          final data = snapshot.data;
          if (data == null) return const Center(child: CircularProgressIndicator());
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Today', style: text.titleMedium),
              const SizedBox(height: 12),
              Text(data.headline, style: text.bodyLarge),
              const SizedBox(height: 8),
              for (final win in data.wins)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text('· $win', style: text.bodyMedium),
                ),
              const SizedBox(height: 20),
              Text('One small next step for tomorrow', style: text.titleMedium),
              const SizedBox(height: 8),
              Text(data.nextStep ?? 'Pick one tiny step tonight.', style: text.bodyLarge),
              const SizedBox(height: 20),
              const Text('Facts only. No scores, no comparisons.'),
            ],
          );
        },
      ),
    );
  }
}
