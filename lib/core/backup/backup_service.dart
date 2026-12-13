import '../storage/key_value_store.dart';
import 'backup_codec.dart';

class BackupService {
  BackupService(this._store, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final KeyValueStore _store;
  final DateTime Function() _clock;

  Future<String> exportText() async {
    final items = await _store.readAll();
    return encodeBackup(items, _clock());
  }

  Future<int> importText(String text) async {
    final items = decodeBackup(text);
    for (final entry in items.entries) {
      final value = entry.value;
      switch (value) {
        case String():
          await _store.writeString(entry.key, value);
        case bool():
          await _store.writeBool(entry.key, value);
        case List<String>():
          await _store.writeList(entry.key, value);
      }
    }
    await _store.refresh();
    return items.length;
  }
}
