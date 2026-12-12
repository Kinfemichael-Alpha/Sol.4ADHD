import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import '../theme/spacing.dart';

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({super.key, required this.child, this.onTap, this.padding});

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Spacing.radius),
        side: BorderSide(color: dark ? SolnestColors.nightSurface : SolnestColors.line),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(Spacing.radius),
        onTap: onTap,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(Spacing.lg),
          child: child,
        ),
      ),
    );
  }
}
