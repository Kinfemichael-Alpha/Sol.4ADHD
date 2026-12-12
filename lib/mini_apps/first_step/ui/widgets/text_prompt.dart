import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class TextPrompt extends StatefulWidget {
  const TextPrompt({
    super.key,
    required this.title,
    required this.hint,
    required this.button,
    required this.onSubmit,
  });

  final String title;
  final String hint;
  final String button;
  final ValueChanged<String> onSubmit;

  @override
  State<TextPrompt> createState() => _TextPromptState();
}

class _TextPromptState extends State<TextPrompt> {
  final TextEditingController _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSubmit(_text.text);
    _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: textTheme.titleMedium),
        const SizedBox(height: Spacing.md),
        TextField(
          controller: _text,
          style: textTheme.bodyLarge,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            hintText: widget.hint,
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Spacing.radius),
              borderSide: BorderSide(color: Theme.of(context).colorScheme.outline, width: 2),
            ),
          ),
        ),
        const SizedBox(height: Spacing.md),
        SunButton(label: widget.button, onPressed: _submit),
      ],
    );
  }
}
