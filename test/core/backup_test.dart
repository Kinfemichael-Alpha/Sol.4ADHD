import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/backup/backup_codec.dart';
import 'package:solnest/core/backup/backup_service.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  final now = DateTime.utc(2026, 12, 13, 10);

  test('export then import restores every value', () async {
    final source = MemoryStore();
    await source.writeString('reminders.items', '[1]');
    await source.writeBool('settings.sound_off', true);
    await source.writeList('wins.items', ['a', 'b']);

    final text = await BackupService(source, clock: () => now).exportText();

    final target = MemoryStore();
    final count = await BackupService(target).importText(text);

    expect(count, 3);
    expect(await target.readString('reminders.items'), '[1]');
    expect(await target.readBool('settings.sound_off'), isTrue);
    expect(await target.readList('wins.items'), ['a', 'b']);
  });

  test('rejects text that is not a Solnest backup', () {
    expect(() => decodeBackup('{"hello": 1}'), throwsFormatException);
    expect(() => decodeBackup('not json'), throwsFormatException);
  });

  test('rejects a bad value type', () {
    const text = '{"format":"solnest-backup","version":1,'
        '"items":{"a.b":{"type":"bool","value":"yes"}}}';
    expect(() => decodeBackup(text), throwsFormatException);
  });

  test('export records the export time in UTC', () {
    final text = encodeBackup({'a.b': 'x'}, now);
    expect(text, contains('2026-12-13T10:00:00.000Z'));
  });
}
