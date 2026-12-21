import 'puzzle_kind.dart';

String _normalize(String text) => text.replaceAll(RegExp(r'\s+'), '').toLowerCase();

/// One challenge. Which fields are used depends on [kind].
class Puzzle {
  const Puzzle({
    required this.kind,
    required this.level,
    required this.prompt,
    this.body = '',
    this.answer = '',
    this.options = const [],
    this.showSeconds = 0,
    this.tiles = const [],
    this.order = const [],
  });

  final PuzzleKind kind;
  final int level;
  final String prompt;
  final String body;
  final String answer;
  final List<String> options;
  final int showSeconds;
  final List<int> tiles;
  final List<int> order;

  bool check(String input) => _normalize(input) == _normalize(answer);
}
