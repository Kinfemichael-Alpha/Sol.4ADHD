import '../../core/mini_app/mini_app.dart';

/// Case-insensitive search over a tool's name, tagline and problem.
List<MiniApp> filterMiniApps(List<MiniApp> apps, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return apps;
  return apps.where((app) {
    return app.name.toLowerCase().contains(q) ||
        app.tagline.toLowerCase().contains(q) ||
        app.problem.toLowerCase().contains(q);
  }).toList();
}
