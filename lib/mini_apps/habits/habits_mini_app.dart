import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/habits_screen.dart';

final MiniApp habitsMiniApp = MiniApp(
  id: 'habits',
  name: 'Habits',
  tagline: 'Build a daily habit',
  problem: 'Building habits',
  problemHint: 'Starting small is hard',
  category: MiniAppCategory.habit,
  icon: Icons.repeat,
  tint: SolnestColors.tintMint,
  builder: (context) => const HabitsScreen(),
);