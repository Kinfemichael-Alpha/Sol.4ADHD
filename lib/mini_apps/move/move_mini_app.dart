import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/move_screen.dart';

final MiniApp moveMiniApp = MiniApp(
  id: 'move',
  name: 'Move',
  tagline: 'Move by hand',
  problem: 'Exercise is hard to start',
  problemHint: 'Track one small workout',
  category: MiniAppCategory.start,
  icon: Icons.fitness_center,
  tint: SolnestColors.tintMint,
  builder: (context) => const MoveScreen(),
);
