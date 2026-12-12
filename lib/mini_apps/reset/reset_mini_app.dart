import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/reset_screen.dart';

final MiniApp resetMiniApp = MiniApp(
  id: 'reset',
  name: 'Reset',
  tagline: 'Pause and breathe',
  problem: 'Being hard on yourself',
  problemHint: 'Self-criticism makes ADHD harder',
  category: MiniAppCategory.calm,
  icon: Icons.self_improvement_outlined,
  tint: SolnestColors.tintMint,
  builder: (context) => const ResetScreen(),
);
