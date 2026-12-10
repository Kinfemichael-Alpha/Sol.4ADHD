import 'package:flutter/widgets.dart';

import '../storage/key_value_store.dart';
import 'handoff_inbox.dart';

typedef OpenMiniApp = void Function(BuildContext context, String id);

class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.store,
    required this.inbox,
    required this.openMiniApp,
    required super.child,
  });

  final KeyValueStore store;
  final HandoffInbox inbox;
  final OpenMiniApp openMiniApp;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope missing above this widget');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      store != oldWidget.store || inbox != oldWidget.inbox;
}
