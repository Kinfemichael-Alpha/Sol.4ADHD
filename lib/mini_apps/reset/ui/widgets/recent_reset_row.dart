import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';
import '../../data/reset_entry.dart';
import '../../logic/relative_time.dart';

class RecentResetRow extends StatelessWidget {
  const RecentResetRow({
    super.key,
    required this.entry,
    required this.now,
  });

  final ResetEntry entry;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.xs),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.sm,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: adaptiveTint(context, SolnestColors.tintIris),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              entry.felt,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: Spacing.sm),
          Expanded(
            child: Text(
              entry.note.isNotEmpty ? entry.note : 'No note',
              style: text.bodyMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            relativeTime(entry.timestamp, now),
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
