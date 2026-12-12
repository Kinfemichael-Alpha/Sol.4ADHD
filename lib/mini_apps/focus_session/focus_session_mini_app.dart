import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/focus_session_screen.dart';

final MiniApp focusSessionMiniApp = MiniApp(
  id: 'focus_session',
  name: 'Focus Session',
  tagline: 'One task, one timer',
  problem: 'Getting distracted',
  problemHint: 'Multitasking scatters attention',
  category: MiniAppCategory.focus,
  icon: Icons.center_focus_strong_outlined,
  tint: SolnestColors.tintSun,
  builder: (context) => const FocusSessionScreen(),
);
