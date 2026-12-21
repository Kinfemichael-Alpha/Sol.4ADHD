import 'dart:convert';

class ActionCheck {
  const ActionCheck({
    required this.id,
    required this.label,
    this.lastCheckedAt,
  });

  final String id;
  final String label;
  final DateTime? lastCheckedAt;

  bool get valid => id.trim().isNotEmpty && label.trim().isNotEmpty;
  bool get done => lastCheckedAt != null;

  ActionCheck mark(DateTime at) =>
      ActionCheck(id: id, label: label, lastCheckedAt: at);

  ActionCheck clear() => ActionCheck(id: id, label: label);

  String encode() => jsonEncode({
        'id': id,
        'label': label,
        'lastCheckedAt': lastCheckedAt?.toIso8601String(),
      });

  static ActionCheck? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final rawAt = m['lastCheckedAt'] as String?;
      final item = ActionCheck(
        id: m['id'] as String? ?? '',
        label: m['label'] as String? ?? '',
        lastCheckedAt: rawAt == null ? null : DateTime.tryParse(rawAt),
      );
      return item.valid ? item : null;
    } catch (_) {
      return null;
    }
  }
}
