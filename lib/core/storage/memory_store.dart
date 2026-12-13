import 'key_value_store.dart';

class MemoryStore implements KeyValueStore {
  final Map<String, Object> _data = {};

  @override
  Future<void> refresh() async {}

  @override
  Future<String?> readString(String key) async => _data[key] as String?;

  @override
  Future<void> writeString(String key, String value) async => _data[key] = value;

  @override
  Future<List<String>> readList(String key) async =>
      List<String>.from(_data[key] as List<String>? ?? const []);

  @override
  Future<void> writeList(String key, List<String> value) async =>
      _data[key] = List<String>.from(value);

  @override
  Future<bool> readBool(String key) async => _data[key] as bool? ?? false;

  @override
  Future<void> writeBool(String key, bool value) async => _data[key] = value;

  @override
  Future<Map<String, Object>> readAll() async => Map<String, Object>.of(_data);
}
