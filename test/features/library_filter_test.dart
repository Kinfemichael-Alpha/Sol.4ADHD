import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/features/library/library_filter.dart';

void main() {
  final apps = buildMiniApps();

  test('empty or blank query returns every tool', () {
    expect(filterMiniApps(apps, ''), apps);
    expect(filterMiniApps(apps, '   '), apps);
  });

  test('matches names, taglines and problems case-insensitively', () {
    expect(filterMiniApps(apps, 'BILLS').map((a) => a.id), contains('bills'));
    expect(
      filterMiniApps(apps, 'focus').map((a) => a.id),
      contains('focus_session'),
    );
  });

  test('returns nothing for an unknown query', () {
    expect(filterMiniApps(apps, 'zzzzz'), isEmpty);
  });
}
