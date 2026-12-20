import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/transition/transition_rules.dart';

class WrapUpNotice extends StatelessWidget {
  const WrapUpNotice({super.key, required this.seconds});

  final int seconds;

  @override
  Widget build(BuildContext context) {
    final notice = wrapUpNotice(seconds);
    if (notice == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.xs),
      child: Text(
        notice,
        style: lexend(14, FontWeight.w600, SolnestColors.tintSun),
        textAlign: TextAlign.center,
      ),
    );
  }
}
