import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';

class FocusTimerDisplay extends StatelessWidget {
  const FocusTimerDisplay({
    super.key,
    required this.progress,
    required this.timeDisplay,
    required this.isWork,
  });

  final double progress;
  final String timeDisplay;
  final bool isWork;

  @override
  Widget build(BuildContext context) {
    final color = isWork ? SolnestColors.sun : SolnestColors.tintMint;
    final trackColor = adaptiveTint(
      context,
      isWork ? SolnestColors.tintSun : SolnestColors.mist,
    );

    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 280,
            height: 280,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 12,
              backgroundColor: trackColor,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                timeDisplay,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
              ),
              const SizedBox(height: Spacing.xs),
              Text(
                isWork ? 'FOCUS' : 'BREAK',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                      letterSpacing: 3,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
