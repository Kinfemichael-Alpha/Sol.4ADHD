import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/mini_app_category.dart';
import '../../core/theme/colors.dart';
import 'ui/screens/bills_screen.dart';

final MiniApp billsMiniApp = MiniApp(
  id: 'bills',
  name: 'Bills',
  tagline: 'Guardrails for money',
  problem: 'Paying late or forgetting',
  problemHint: 'See what is due before it is overdue',
  category: MiniAppCategory.remember,
  icon: Icons.receipt_long_outlined,
  tint: SolnestColors.tintIris,
  builder: (context) => const BillsScreen(),
);
