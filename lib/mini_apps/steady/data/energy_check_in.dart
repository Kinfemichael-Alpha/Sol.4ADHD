import 'dart:convert';

class EnergyCheckIn {
  const EnergyCheckIn({required this.level, required this.at});

  final int level; // 1 low, 2 okay, 3 good
  final DateTime at;

  String encode() => jsonEncode({'level': level, 'at': at.toIso8601String()});

  static EnergyCheckIn? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final level = m['level'] as int?;
      final at = DateTime.tryParse(m['at'] as String? ?? '');
      if (level == null || level < 1 || level > 3 || at == null) return null;
      return EnergyCheckIn(level: level, at: at);
    } catch (_) {
      return null;
    }
  }
}
