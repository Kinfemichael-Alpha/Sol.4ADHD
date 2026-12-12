import 'package:material_ui/material_ui.dart';

import '../theme/spacing.dart';

class MiniAppPlaceholder extends StatelessWidget {
  const MiniAppPlaceholder({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: Text(message, style: text.bodyLarge),
      ),
    );
  }
}
