import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/did_i_do_it_screen.dart';

final MiniApp didIDoItMiniApp = MiniApp(
  id: 'did_i_do_it',
  name: 'Did I do it?',
  tagline: 'One tap now, certainty later',
  problem: 'Forget if I did something',
  problemHint: 'Door, stove, medicine, keys',
  category: MiniAppCategory.remember,
  icon: Icons.task_alt_outlined,
  tint: SolnestColors.tintMint,
  builder: (context) => const DidIDoItScreen(),
);
