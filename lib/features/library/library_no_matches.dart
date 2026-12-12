import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';

class LibraryNoMatches extends StatelessWidget {
  const LibraryNoMatches({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: Text(
          'No tools match "$query".',
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
