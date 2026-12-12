import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';

class PartnerAvatar extends StatelessWidget {
  const PartnerAvatar({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: SolnestColors.tintIris,
        shape: BoxShape.circle,
        border: Border.all(color: SolnestColors.nest.withOpacity(0.3), width: 3),
      ),
      child: Icon(
        Icons.person_outline,
        size: size * 0.5,
        color: SolnestColors.nest,
      ),
    );
  }
}
