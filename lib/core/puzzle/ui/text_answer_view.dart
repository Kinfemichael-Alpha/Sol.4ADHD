import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';
import '../../widgets/sun_button.dart';

/// A text box and a Check button.
class TextAnswerView extends StatefulWidget {
  const TextAnswerView({
    super.key,
    required this.onSubmit,
    this.numeric = false,
    this.hint = 'Your answer',
  });

  final ValueChanged<String> onSubmit;
  final bool numeric;
  final String hint;

  @override
  State<TextAnswerView> createState() => _TextAnswerViewState();
}

class _TextAnswerViewState extends State<TextAnswerView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          autofocus: true,
          textAlign: TextAlign.center,
          keyboardType: widget.numeric ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(hintText: widget.hint),
          onSubmitted: widget.onSubmit,
        ),
        const SizedBox(height: Spacing.md),
        SunButton(label: 'Check', onPressed: () => widget.onSubmit(_controller.text)),
      ],
    );
  }
}
