import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../mini_apps/habits/data/habit_repository.dart';
import '../../mini_apps/move/data/move_repository.dart';
import '../../mini_apps/wins/data/win_repository.dart';
import 'weekly_summary.dart';

class WeeklyReviewScreen extends StatelessWidget {
  const WeeklyReviewScreen({super.key, required this.store});

  final KeyValueStore store;

  Future<WeeklySummary> _load() async {
    final wins = await WinRepository(store).load();
    final log = await HabitRepository(store).loadLog();
    final moves = await MoveRepository(store).loadSessions();
    return summarizeWeek(
      wins: wins,
      habitLog: log,
      moveSessions: moves,
      today: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly review')),
      body: FutureBuilder<WeeklySummary>(
        future: _load(),
        builder: (context, snapshot) {
          final data = snapshot.data;
          if (data == null) return const Center(child: CircularProgressIndicator());
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Last 7 days', style: text.titleMedium),
              const SizedBox(height: 12),
              Text(data.sentence, style: text.bodyLarge),
              const SizedBox(height: 16),
              Text('${data.wins} wins noted', style: text.bodyLarge),
              const SizedBox(height: 8),
              Text('${data.checkIns} habit check-ins', style: text.bodyLarge),
              const SizedBox(height: 8),
              Text('${data.moveSessions} Move sessions', style: text.bodyLarge),
              const SizedBox(height: 16),
              const Text('Every step counts, even the small ones.'),
            ],
          );
        },
      ),
    );
  }
}
