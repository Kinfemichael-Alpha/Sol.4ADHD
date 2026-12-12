import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class ThoughtInput extends StatefulWidget {
  const ThoughtInput({super.key, required this.onSave});

  final ValueChanged<String> onSave;

  @override
  State<ThoughtInput> createState() => _ThoughtInputState();
}

class _ThoughtInputState extends State<ThoughtInput> {
  final TextEditingController _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _save() {
    widget.onSave(_text.text);
    _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("What's on your mind?", style: textTheme.titleMedium),
        const SizedBox(height: Spacing.md),
        TextField(
          controller: _text,
          minLines: 4,
          maxLines: 4,
          style: textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: 'Type it. Sort it later.',
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Spacing.radius),
              borderSide: BorderSide(color: Theme.of(context).colorScheme.outline, width: 2),
            ),
          ),
        ),
        const SizedBox(height: Spacing.md),
        SunButton(label: 'Save', onPressed: _save),
      ],
    );
  }
}
