import 'mini_app.dart';
import 'mini_app_category.dart';

class MiniAppRegistry {
  MiniAppRegistry(List<MiniApp> apps)
      : _apps = List<MiniApp>.unmodifiable(apps),
        assert(
          apps.map((a) => a.id).toSet().length == apps.length,
          'Mini app ids must be unique',
        );

  final List<MiniApp> _apps;

  List<MiniApp> get all => _apps;

  MiniApp? byId(String id) {
    for (final app in _apps) {
      if (app.id == id) return app;
    }
    return null;
  }

  Map<MiniAppCategory, List<MiniApp>> byCategory() {
    final result = <MiniAppCategory, List<MiniApp>>{};
    for (final category in MiniAppCategory.values) {
      final inCategory = _apps.where((a) => a.category == category).toList();
      if (inCategory.isNotEmpty) result[category] = inCategory;
    }
    return result;
  }
}
