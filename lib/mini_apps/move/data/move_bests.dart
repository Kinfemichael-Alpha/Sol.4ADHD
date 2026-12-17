import 'dart:convert';

/// The user's own best result per exercise. Never compared with anyone else.
class MoveBests {
  const MoveBests(this._values);

  static const empty = MoveBests({});

  final Map<String, int> _values;

  int of(String id) => _values[id] ?? 0;

  /// Returns a new value only when [value] beats the stored best.
  MoveBests withResult(String id, int value) =>
      value > of(id) ? MoveBests({..._values, id: value}) : this;

  String encode() => jsonEncode(_values);

  static MoveBests decode(String? raw) {
    if (raw == null || raw.isEmpty) return empty;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return empty;
      final values = <String, int>{};
      decoded.forEach((key, value) {
        if (value is int && value > 0) values[key] = value;
      });
      return MoveBests(values);
    } on FormatException {
      return empty;
    }
  }
}
