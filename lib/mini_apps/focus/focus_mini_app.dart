import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/focus_screen.dart';

final MiniApp focusMiniApp = MiniApp(
  id: 'focus',
  name: 'Focus Bubble',
  tagline: 'Quiet block, one step',
  problem: 'Distraction during a block',
  problemHint: 'Park thoughts, keep going',
  category: MiniAppCategory.time,
  icon: Icons.bubble_chart,
  tint: SolnestColors.tintIris,
  builder: (context) => const FocusScreen(),
);
