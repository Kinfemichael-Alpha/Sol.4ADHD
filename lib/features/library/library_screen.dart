import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/nest_controller.dart';
import '../../core/theme/spacing.dart';
import 'library_filter.dart';
import 'library_no_matches.dart';
import 'library_row.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key, required this.controller});

  final NestController controller;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Tool library', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final groups = widget.controller.registry.byCategory();
          final matches = {
            for (final entry in groups.entries)
              entry.key: filterMiniApps(entry.value, _query),
          }..removeWhere((_, apps) => apps.isEmpty);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.screen,
                  vertical: Spacing.sm,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search tools',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              Expanded(
                child: matches.isEmpty
                    ? LibraryNoMatches(query: _query)
                    : ListView(
                        padding: const EdgeInsets.all(Spacing.screen),
                        children: [
                          Text('Add what helps. Ignore the rest.',
                              style: text.bodyLarge),
                          for (final entry in matches.entries) ...[
                            const SizedBox(height: Spacing.xl),
                            Text(entry.key.label, style: text.bodyMedium),
                            const SizedBox(height: Spacing.sm),
                            for (final app in entry.value) ...[
                              LibraryRow(
                                app: app,
                                added: widget.controller.isInstalled(app.id),
                                onAdd: () => widget.controller.install(app.id),
                                onRemove: () =>
                                    widget.controller.remove(app.id),
                              ),
                              const SizedBox(height: Spacing.sm),
                            ],
                          ],
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
