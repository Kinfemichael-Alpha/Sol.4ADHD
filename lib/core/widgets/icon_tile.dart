import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class IconTile extends StatelessWidget {
  const IconTile({super.key, required this.icon, required this.tint, this.size = 48});

  final IconData icon;
  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: ExcludeSemantics(
        child: Icon(icon, color: SolnestColors.ink, size: size * 0.54),
      ),
    );
  }
}
