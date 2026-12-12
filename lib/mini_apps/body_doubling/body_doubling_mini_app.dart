import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/body_doubling_screen.dart';

final MiniApp bodyDoublingMiniApp = MiniApp(
  id: 'body_doubling',
  name: 'Body Doubling',
  tagline: 'Never work alone',
  problem: 'Starting tasks alone',
  problemHint: 'Having someone nearby makes it easier',
  category: MiniAppCategory.start,
  icon: Icons.people_outline,
  tint: SolnestColors.tintIris,
  builder: (context) => const BodyDoublingScreen(),
);
