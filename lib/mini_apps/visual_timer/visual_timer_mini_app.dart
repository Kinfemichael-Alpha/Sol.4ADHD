import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/visual_timer_screen.dart';

final MiniApp visualTimerMiniApp = MiniApp(
  id: 'visual_timer',
  name: 'Visual Timer',
  tagline: 'See time passing',
  problem: 'Losing track of time',
  problemHint: 'Hours slip by unnoticed',
  category: MiniAppCategory.time,
  icon: Icons.timelapse,
  tint: SolnestColors.tintMint,
  builder: (context) => const VisualTimerScreen(),
);
