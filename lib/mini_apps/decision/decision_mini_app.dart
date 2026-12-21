import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/decision_screen.dart';

final MiniApp decisionMiniApp = MiniApp(
  id: 'decision',
  name: 'Enough',
  tagline: 'Pick one of three',
  problem: 'Too many choices',
  problemHint: 'Defaults + 60-second timer',
  category: MiniAppCategory.start,
  icon: Icons.tune,
  tint: SolnestColors.tintSun,
  builder: (context) => const DecisionScreen(),
);
