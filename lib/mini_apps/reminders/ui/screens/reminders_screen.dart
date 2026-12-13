import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/widgets/undo_snack.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/local_notification_scheduler.dart';
import '../../data/reminder.dart';
import '../../data/reminder_repository.dart';
import '../../logic/reminders_controller.dart';
import '../widgets/add_reminder_sheet.dart';
import '../widgets/edit_reminder_sheet.dart';
import '../widgets/permission_banner.dart';
import '../widgets/reminder_tile.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> with WidgetsBindingObserver {
  RemindersController? _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    final controller = RemindersController(
      ReminderRepository(scope.store),
      LocalNotificationScheduler(store: scope.store),
    );
    _controller = controller;
    controller.load().then((_) {
      final handoff = scope.inbox.take('reminders');
      if (handoff != null && mounted) _add(handoff.payload);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _controller?.load();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add([String initial = '']) async {
    final result = await showAddReminderSheet(context, initial);
    if (result != null) await _controller!.add(result.text, result.due);
  }

  Future<void> _edit(Reminder r) async {
    final result = await showEditReminderSheet(context, r);
    if (result != null) await _controller!.edit(r.id, text: result.text, due: result.due);
  }

  Future<void> _act(Reminder r, String action) async {
    final before = await _controller!.act(r.id, action);
    if (before != null && mounted) {
      showUndoSnack(context, 'Updated', () => _controller!.restore(before));
    }
  }

  Future<void> _delete(Reminder r) async {
    final removed = await _controller!.remove(r.id);
    if (removed != null && mounted) {
      showUndoSnack(context, 'Reminder deleted', () => _controller!.restore(removed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Reminders', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('New reminder'),
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(Spacing.screen, Spacing.sm, Spacing.screen, 96),
          children: [
            if (!controller.permitted) PermissionBanner(onAllow: controller.requestPermissions),
            if (controller.upcoming.isEmpty && controller.permitted)
              Text('Nothing scheduled. Add one and it will keep nudging you until you answer.', style: text.bodyLarge),
            for (final r in controller.upcoming) ...[
              ReminderTile(
                reminder: r,
                onAction: (a) => _act(r, a),
                onEdit: () => _edit(r),
                onDelete: () => _delete(r),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
