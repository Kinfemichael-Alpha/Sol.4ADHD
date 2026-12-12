import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class AffirmationCard extends StatelessWidget {
  const AffirmationCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Spacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            SolnestColors.nest.withOpacity(0.1),
            SolnestColors.tintIris,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(Spacing.radius),
      ),
      child: Column(
        children: [
          Icon(
            Icons.self_improvement,
            size: 48,
            color: SolnestColors.nest,
          ),
          const SizedBox(height: Spacing.md),
          Text(
            text,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
