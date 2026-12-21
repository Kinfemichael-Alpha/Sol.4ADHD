import 'dart:convert';

class FinderItem {
  const FinderItem({
    required this.id,
    required this.label,
    required this.note,
    this.photoPath,
    required this.savedAt,
  });

  final String id;
  final String label;
  final String note;
  final String? photoPath;
  final DateTime savedAt;

  bool get valid => id.trim().isNotEmpty && label.trim().isNotEmpty;

  String encode() => jsonEncode({
        'id': id,
        'label': label,
        'note': note,
        'photoPath': photoPath,
        'savedAt': savedAt.toIso8601String(),
      });

  static FinderItem? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final at = DateTime.tryParse(m['savedAt'] as String? ?? '');
      final item = FinderItem(
        id: m['id'] as String? ?? '',
        label: m['label'] as String? ?? '',
        note: m['note'] as String? ?? '',
        photoPath: m['photoPath'] as String?,
        savedAt: at ?? DateTime(1970),
      );
      return item.valid ? item : null;
    } catch (_) {
      return null;
    }
  }
}
