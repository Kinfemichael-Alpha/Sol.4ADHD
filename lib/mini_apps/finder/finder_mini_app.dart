import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/finder_screen.dart';

final MiniApp finderMiniApp = MiniApp(
  id: 'finder',
  name: 'Finder',
  tagline: 'Find things, confirm actions',
  problem: 'Lost items and did-I-do-it doubt',
  problemHint: 'Local notes, photo, one tap',
  category: MiniAppCategory.remember,
  icon: Icons.search,
  tint: SolnestColors.tintMint,
  builder: (context) => const FinderScreen(),
);
