import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../core/widget/home_widget_sink.dart';
import '../../mini_apps/reminders/data/reminder_repository.dart';
import 'widget_lines.dart';

/// Sends today's reminders to the home-screen widget when the app starts
/// and whenever it goes to the background.
class WidgetSyncListener extends StatefulWidget {
  const WidgetSyncListener({
    super.key,
    required this.store,
    required this.sink,
    required this.child,
  });

  final KeyValueStore store;
  final HomeWidgetSink sink;
  final Widget child;

  @override
  State<WidgetSyncListener> createState() => _WidgetSyncListenerState();
}

class _WidgetSyncListenerState extends State<WidgetSyncListener>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.resumed) {
      _sync();
    }
  }

  Future<void> _sync() async {
    final reminders = await ReminderRepository(widget.store).load();
    await widget.sink.update(widgetLines(reminders, DateTime.now()));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
