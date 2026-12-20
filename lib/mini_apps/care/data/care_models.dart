import 'dart:convert';

enum CareKind { water, meal, meds, move, sleep }

extension CareKindX on CareKind {
  String get label => switch (this) {
        CareKind.water => 'Water',
        CareKind.meal => 'Meal',
        CareKind.meds => 'Meds',
        CareKind.move => 'Move',
        CareKind.sleep => 'Sleep',
      };
  static CareKind? from(String raw) {
    for (final k in CareKind.values) {
      if (k.name == raw) return k;
    }
    return null;
  }
}

class CareRoutine {
  const CareRoutine({
    required this.id,
    required this.kind,
    required this.name,
    this.enabled = false,
    this.times = const [],
  });

  final String id;
  final CareKind kind;
  final String name;
  final bool enabled;
  final List<String> times; // HH:mm

  CareRoutine copyWith({bool? enabled, List<String>? times}) => CareRoutine(
        id: id,
        kind: kind,
        name: name,
        enabled: enabled ?? this.enabled,
        times: times ?? this.times,
      );

  String encode() => jsonEncode({
        'id': id,
        'kind': kind.name,
        'name': name,
        'enabled': enabled,
        'times': times,
      });

  static CareRoutine? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final kind = CareKindX.from(m['kind'] as String? ?? '');
      final id = m['id'] as String?;
      final name = m['name'] as String?;
      if (kind == null || id == null || name == null) return null;
      final times = [
        for (final t in (m['times'] as List? ?? const []))
          if (t is String) t,
      ];
      return CareRoutine(
        id: id,
        kind: kind,
        name: name,
        enabled: m['enabled'] as bool? ?? false,
        times: times,
      );
    } catch (_) {
      return null;
    }
  }
}

class CareLogEntry {
  const CareLogEntry({required this.routineId, required this.at});

  final String routineId;
  final DateTime at;

  String encode() => jsonEncode({
        'routineId': routineId,
        'at': at.toIso8601String(),
      });

  static CareLogEntry? decode(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final id = m['routineId'] as String?;
      final at = DateTime.tryParse(m['at'] as String? ?? '');
      if (id == null || at == null) return null;
      return CareLogEntry(routineId: id, at: at);
    } catch (_) {
      return null;
    }
  }
}
