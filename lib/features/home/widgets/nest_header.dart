import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/solnest_logo.dart';

class NestHeader extends StatelessWidget {
  const NestHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Your nest', style: Theme.of(context).textTheme.headlineMedium),
        const SolnestLogo(),
      ],
    );
  }
}
