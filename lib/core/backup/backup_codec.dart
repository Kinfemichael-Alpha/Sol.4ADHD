import 'dart:convert';

const backupFormat = 'solnest-backup';
const backupVersion = 1;

String encodeBackup(Map<String, Object> items, DateTime exportedAt) {
  final encoded = <String, Object>{};
  items.forEach((key, value) {
    encoded[key] = switch (value) {
      String() => {'type': 'string', 'value': value},
      bool() => {'type': 'bool', 'value': value},
      List<String>() => {'type': 'list', 'value': value},
      _ => throw FormatException('Unsupported value for $key'),
    };
  });
  return const JsonEncoder.withIndent('  ').convert({
    'format': backupFormat,
    'version': backupVersion,
    'exported': exportedAt.toUtc().toIso8601String(),
    'items': encoded,
  });
}

Map<String, Object> decodeBackup(String text) {
  final root = jsonDecode(text);
  if (root is! Map || root['format'] != backupFormat) {
    throw const FormatException('This is not a Solnest backup.');
  }
  if (root['version'] != backupVersion) {
    throw const FormatException('This backup version is not supported.');
  }
  final rawItems = root['items'];
  if (rawItems is! Map) {
    throw const FormatException('The backup has no items.');
  }
  final items = <String, Object>{};
  rawItems.forEach((key, entry) {
    if (key is! String || key.length > 100 || entry is! Map) {
      throw const FormatException('The backup has a bad entry.');
    }
    items[key] = _decodeEntry(key, entry);
  });
  return items;
}

Object _decodeEntry(String key, Map entry) {
  final value = entry['value'];
  switch (entry['type']) {
    case 'string' when value is String:
      return value;
    case 'bool' when value is bool:
      return value;
    case 'list' when value is List && value.every((e) => e is String):
      return List<String>.from(value);
  }
  throw FormatException('The backup has a bad value for $key.');
}
