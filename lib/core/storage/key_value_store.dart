abstract class KeyValueStore {
  Future<void> refresh();
  Future<String?> readString(String key);
  Future<void> writeString(String key, String value);
  Future<List<String>> readList(String key);
  Future<void> writeList(String key, List<String> value);
  Future<bool> readBool(String key);
  Future<void> writeBool(String key, bool value);
  Future<Map<String, Object>> readAll();
}
