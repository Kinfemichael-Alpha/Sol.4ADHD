import 'dart:convert';

class TransitionState {
  const TransitionState({
    required this.title,
    required this.step,
    required this.at,
  });

  final String title;
  final String step;
  final DateTime at;

  bool get valid => title.trim().isNotEmpty && at.year >= 2000;

  String encode() => jsonEncode({
        'title': title,
        'step': step,
        'at': at.toIso8601String(),
      });

  static TransitionState? decode(String raw) {
    if (raw.isEmpty) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final at = DateTime.tryParse(m['at'] as String? ?? '');
      final title = m['title'] as String?;
      if (at == null || title == null) return null;
      final state = TransitionState(
        title: title,
        step: m['step'] as String? ?? '',
        at: at,
      );
      return state.valid ? state : null;
    } catch (_) {
      return null;
    }
  }
}
