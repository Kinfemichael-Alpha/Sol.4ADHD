import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/launch_pads_screen.dart';

final MiniApp launchPadsMiniApp = MiniApp(
  id: 'launch_pads',
  name: 'Launch pads',
  tagline: 'Check once, then go',
  problem: 'Forget things when leaving',
  problemHint: 'Home, bed, work',
  category: MiniAppCategory.start,
  icon: Icons.checklist_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const LaunchPadsScreen(),
);
