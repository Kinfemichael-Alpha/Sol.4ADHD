import 'package:material_ui/material_ui.dart';

import 'guide_content.dart';
import 'guide_section.dart';

/// The in-app user guide: one expandable card per topic.
class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key, this.sections = guideSections});

  final List<GuideSection> sections;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('User guide')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Tap a topic to open it.', style: text.bodyLarge),
          const SizedBox(height: 12),
          for (final section in sections)
            Card(
              child: ExpansionTile(
                title: Text(section.title),
                subtitle: Text(section.summary),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  for (var i = 0; i < section.steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text('${i + 1}. ${section.steps[i]}'),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
