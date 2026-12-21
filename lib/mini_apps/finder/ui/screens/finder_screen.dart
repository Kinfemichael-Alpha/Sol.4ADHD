import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/photo/channel_photo_path_picker.dart';
import '../../../../core/photo/photo_path_picker.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/finder_repository.dart';
import '../../logic/finder_controller.dart';
import '../widgets/add_spot_form.dart';
import '../widgets/checks_card.dart';
import '../widgets/spot_tile.dart';

class FinderScreen extends StatefulWidget {
  const FinderScreen({super.key, this.picker});

  final PhotoPathPicker? picker;

  @override
  State<FinderScreen> createState() => _FinderScreenState();
}

class _FinderScreenState extends State<FinderScreen> {
  FinderController? _controller;
  late final PhotoPathPicker _picker;

  @override
  void initState() {
    super.initState();
    _picker = widget.picker ?? ChannelPhotoPathPicker();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    _controller = FinderController(FinderRepository(AppScope.of(context).store));
    _controller!.load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Finder', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            ChecksCard(checks: c.checks, onToggle: c.toggleCheck),
            const SizedBox(height: Spacing.md),
            AddSpotForm(picker: _picker, onAdd: c.addItem),
            const SizedBox(height: Spacing.md),
            Text('Saved spots', style: text.titleMedium),
            const SizedBox(height: Spacing.sm),
            if (c.items.isEmpty)
              Text('No spots yet. Save a note when you put something down.', style: text.bodyMedium),
            for (final item in c.items) ...[
              SpotTile(item: item, onDelete: () => c.removeItem(item.id)),
              const SizedBox(height: Spacing.sm),
            ],
            const SizedBox(height: Spacing.sm),
            Text('Notes and photos stay on this phone. No account, no sync.', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
