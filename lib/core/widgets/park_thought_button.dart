import 'package:material_ui/material_ui.dart';

import '../mini_app/app_scope.dart';

/// "Park a thought": save a stray thought without leaving the timer.
/// Hidden when the app gives no place to park thoughts.
class ParkThoughtButton extends StatelessWidget {
  const ParkThoughtButton({super.key, this.color});

  final Color? color;

  Future<void> _park(BuildContext context, ParkThought park) async {
    final text = await showDialog<String>(
      context: context,
      builder: (_) => const _ParkDialog(),
    );
    if (text == null || text.trim().isEmpty) return;
    final saved = await park(text);
    if (saved && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Parked. Back to what you were doing.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final park = context.dependOnInheritedWidgetOfExactType<AppScope>()?.parkThought;
    if (park == null) return const SizedBox.shrink();
    return TextButton(
      onPressed: () => _park(context, park),
      child: Text('Park a thought', style: TextStyle(color: color)),
    );
  }
}

class _ParkDialog extends StatefulWidget {
  const _ParkDialog();

  @override
  State<_ParkDialog> createState() => _ParkDialogState();
}

class _ParkDialogState extends State<_ParkDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Park a thought'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 200,
        decoration: const InputDecoration(hintText: 'It will wait in Brain Dump'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Park it'),
        ),
      ],
    );
  }
}
