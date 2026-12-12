import 'package:material_ui/material_ui.dart';

import 'mini_app_category.dart';

class MiniApp {
  const MiniApp({
    required this.id,
    required this.name,
    required this.tagline,
    required this.problem,
    required this.problemHint,
    required this.category,
    required this.icon,
    required this.tint,
    required this.builder,
  });

  final String id;
  final String name;
  final String tagline;
  final String problem;
  final String problemHint;
  final MiniAppCategory category;
  final IconData icon;
  final Color tint;
  final WidgetBuilder builder;
}
