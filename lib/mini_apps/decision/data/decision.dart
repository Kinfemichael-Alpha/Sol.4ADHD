import 'dart:convert';

class Decision {
  const Decision({
    required this.id,
    required this.question,
    required this.options,
    this.usual,
  });

  final String id;
  final String question;
  final List<String> options;
  final String? usual;

  bool get valid =>
      id.trim().isNotEmpty &&
      question.trim().isNotEmpty &&
      options.length >= 2 &&
      options.length <= 3 &&
      options.every((option) => option.trim().isNotEmpty);

  Decision withUsual(String? value) => Decision(
        id: id,
        question: question,
        options: options,
        usual: value,
      );

  String encode() => jsonEncode({
        'id': id,
        'question': question,
        'options': options,
        'usual': usual,
      });

  static Decision? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final id = m['id'] as String?;
      final question = m['question'] as String?;
      if (id == null || question == null) return null;
      final options = (m['options'] as List?)
              ?.map((option) => option.toString())
              .toList() ??
          const <String>[];
      String? usual;
      final rawUsual = m['usual'] as String?;
      if (rawUsual != null && rawUsual.trim().isNotEmpty) {
        usual = rawUsual.trim();
      }
      final item = Decision(
        id: id,
        question: question,
        options: options,
        usual: usual,
      );
      return item.valid ? item : null;
    } catch (_) {
      return null;
    }
  }
}
