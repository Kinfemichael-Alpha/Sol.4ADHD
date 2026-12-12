import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/wins_screen.dart';

final MiniApp winsMiniApp = MiniApp(
  id: 'wins',
  name: 'Wins',
  tagline: 'Notice the good stuff',
  problem: 'Hard to see progress',
  problemHint: 'Small wins build self-trust',
  category: MiniAppCategory.remember,
  icon: Icons.emoji_events_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const WinsScreen(),
);
