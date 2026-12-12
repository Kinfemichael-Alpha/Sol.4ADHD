import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/first_step_screen.dart';

final MiniApp firstStepMiniApp = MiniApp(
  id: 'first_step',
  name: 'First Step',
  tagline: 'One small action',
  problem: 'Getting started',
  problemHint: 'The task feels too big',
  category: MiniAppCategory.start,
  icon: Icons.stairs_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const FirstStepScreen(),
);
