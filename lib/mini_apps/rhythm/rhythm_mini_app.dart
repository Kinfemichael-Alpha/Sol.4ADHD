import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/rhythm_screen.dart';

final MiniApp rhythmMiniApp = MiniApp(
  id: 'rhythm',
  name: 'Rhythm',
  tagline: 'Learn your own timing',
  problem: 'Wrong reminders and buffers',
  problemHint: 'Local stats, no cloud',
  category: MiniAppCategory.habit,
  icon: Icons.timeline_outlined,
  tint: SolnestColors.tintMint,
  builder: (context) => const RhythmScreen(),
);
