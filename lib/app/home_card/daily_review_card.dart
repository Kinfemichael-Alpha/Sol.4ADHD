import 'package:material_ui/material_ui.dart';

import '../../core/widgets/surface_card.dart';

class DailyReviewCard extends StatelessWidget {
  const DailyReviewCard({super.key, required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onOpen,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.today_outlined),
        title: Text('Daily review', style: Theme.of(context).textTheme.titleMedium),
        subtitle: const Text('What got done + one small next step'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
