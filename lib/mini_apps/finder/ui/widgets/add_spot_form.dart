import 'package:material_ui/material_ui.dart';

import '../../../../core/photo/photo_path_picker.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class AddSpotForm extends StatefulWidget {
  const AddSpotForm({super.key, required this.picker, required this.onAdd});

  final PhotoPathPicker picker;
  final Future<void> Function({
    required String label,
    required String note,
    String? photoPath,
  }) onAdd;

  @override
  State<AddSpotForm> createState() => _AddSpotFormState();
}

class _AddSpotFormState extends State<AddSpotForm> {
  final _label = TextEditingController();
  final _note = TextEditingController();
  String? _photoPath;

  @override
  void dispose() {
    _label.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final path = await widget.picker.pick();
    if (!mounted || path == null) return;
    setState(() => _photoPath = path);
  }

  Future<void> _submit() async {
    final label = _label.text.trim();
    if (label.isEmpty) return;
    await widget.onAdd(label: label, note: _note.text, photoPath: _photoPath);
    if (!mounted) return;
    setState(() {
      _label.clear();
      _note.clear();
      _photoPath = null;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final photo = _photoPath;
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Where I put it', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          TextField(
            controller: _label,
            maxLength: 60,
            decoration: const InputDecoration(labelText: 'Item (keys, wallet, docs)'),
          ),
          TextField(
            controller: _note,
            maxLength: 120,
            decoration: const InputDecoration(labelText: 'Place note (optional)'),
          ),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            OutlinedButton.icon(
              onPressed: _pickPhoto,
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text(photo == null ? 'Add photo' : 'Photo saved'),
            ),
            if (photo != null) ...[
              const SizedBox(width: Spacing.sm),
              TextButton(
                onPressed: () => setState(() => _photoPath = null),
                child: const Text('Remove'),
              ),
            ],
          ]),
          const SizedBox(height: Spacing.sm),
          FilledButton(onPressed: _submit, child: const Text('Save spot')),
        ]),
      ),
    );
  }
}
