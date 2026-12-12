import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class AffirmationCard extends StatelessWidget {
  const AffirmationCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = dark
        ? [
            Color.alphaBlend(
              SolnestColors.nest.withOpacity(0.22),
              scheme.surface,
            ),
            Color.alphaBlend(
              SolnestColors.tintIris.withOpacity(0.16),
              scheme.surface,
            ),
          ]
        : [
            SolnestColors.nest.withOpacity(0.1),
            SolnestColors.tintIris,
          ];
    return Container(
      padding: const EdgeInsets.all(Spacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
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
            color: dark ? scheme.primary : SolnestColors.nest,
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
