import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/reminders_screen.dart';

final MiniApp remindersMiniApp = MiniApp(
  id: 'reminders',
  name: 'Reminders',
  tagline: 'Nudges that do not give up',
  problem: 'Forgetting to do things',
  problemHint: 'A single alert is easy to miss',
  category: MiniAppCategory.remember,
  icon: Icons.notifications_active_outlined,
  tint: SolnestColors.tintIris,
  builder: (context) => const RemindersScreen(),
);
