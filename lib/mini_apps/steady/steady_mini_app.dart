import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/steady_screen.dart';

final MiniApp steadyMiniApp = MiniApp(
  id: 'steady',
  name: 'Steady',
  tagline: 'Safety rails for low days',
  problem: 'Big plans on low energy',
  problemHint: 'Shrink the plan, reset, restart',
  category: MiniAppCategory.habit,
  icon: Icons.psychology_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const SteadyScreen(),
);
