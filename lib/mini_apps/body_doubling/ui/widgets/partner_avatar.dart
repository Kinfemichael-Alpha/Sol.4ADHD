import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/tints.dart';

class PartnerAvatar extends StatelessWidget {
  const PartnerAvatar({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: adaptiveTint(context, SolnestColors.tintIris),
        shape: BoxShape.circle,
        border: Border.all(color: scheme.primary.withOpacity(0.3), width: 3),
      ),
      child: Icon(
        Icons.person_outline,
        size: size * 0.5,
        color: scheme.primary,
      ),
    );
  }
}
