import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/care_screen.dart';

final MiniApp careMiniApp = MiniApp(
  id: 'care',
  name: 'Care',
  tagline: 'Gentle body cues',
  problem: 'Forgetting body care',
  problemHint: 'Water, food, meds, rest',
  category: MiniAppCategory.habit,
  icon: Icons.favorite_outline,
  tint: SolnestColors.tintMint,
  builder: (context) => const CareScreen(),
);
