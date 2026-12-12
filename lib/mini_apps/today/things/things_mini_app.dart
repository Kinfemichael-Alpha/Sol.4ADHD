import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/today_screen.dart';

final MiniApp todayThingsMiniApp = MiniApp(
  id: 'today_things',
  name: 'Today',
  tagline: 'Just 3 things',
  problem: 'Everything feels urgent',
  problemHint: 'Too many priorities = no priorities',
  category: MiniAppCategory.plan,
  icon: Icons.filter_3_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const TodayScreen(),
);
