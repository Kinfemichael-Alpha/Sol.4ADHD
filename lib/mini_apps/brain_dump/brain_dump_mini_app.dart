import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/brain_dump_screen.dart';

final MiniApp brainDumpMiniApp = MiniApp(
  id: 'brain_dump',
  name: 'Brain Dump',
  tagline: 'Catch a thought fast',
  problem: 'Remembering things',
  problemHint: 'Thoughts vanish too fast',
  category: MiniAppCategory.remember,
  icon: Icons.move_to_inbox_outlined,
  tint: SolnestColors.tintIris,
  builder: (context) => const BrainDumpScreen(),
);
