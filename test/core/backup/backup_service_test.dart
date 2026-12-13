import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/backup/backup_manifest.dart';
import 'package:solnest/core/backup/backup_service.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  final now = DateTime.utc(2026, 12, 13, 9, 30);

  const manifest = BackupManifest([
    BackupEntry('test.list', BackupEntryKind.list),
    BackupEntry('test.string', BackupEntryKind.string),
    BackupEntry('test.bool', BackupEntryKind.bool),
  ]);

  BackupService make(MemoryStore store) =>
      BackupService(store, manifest, clock: () => now);

  test('export round trips through restore', () async {
    final source = MemoryStore();
    await source.writeList('test.list', ['a', 'b']);
    await source.writeString('test.string', 'hello');
    await source.writeBool('test.bool', true);

    final json = await make(source).export();
    final target = MemoryStore();
    final result = await make(target).restore(json);

    expect(result.ok, isTrue);
    expect(result.count, 3);
    expect(await target.readList('test.list'), ['a', 'b']);
    expect(await target.readString('test.string'), 'hello');
    expect(await target.readBool('test.bool'), isTrue);
  });

  test('export records the clock and the app name', () async {
    final data = jsonDecode(await make(MemoryStore()).export()) as Map<String, dynamic>;
    expect(data['app'], 'Solnest');
    expect(data['format'], 1);
    expect(data['exportedAt'], now.toIso8601String());
  });

  test('invalid json is rejected without writes', () async {
    final store = MemoryStore();
    await store.writeList('test.list', ['keep']);
    final result = await make(store).restore('not json');
    expect(result.ok, isFalse);
    expect(await store.readList('test.list'), ['keep']);
  });

  test('wrong app or format is rejected', () async {
    final store = MemoryStore();
    final service = make(store);
    final badApp = jsonEncode({'app': 'Other', 'format': 1, 'entries': {}});
    final badFormat = jsonEncode({'app': 'Solnest', 'format': 99, 'entries': {}});
    expect((await service.restore(badApp)).ok, isFalse);
    expect((await service.restore(badFormat)).ok, isFalse);
  });

  test('one bad value rejects the whole restore', () async {
    final store = MemoryStore();
    await store.writeString('test.string', 'keep');
    final json = jsonEncode({
      'app': 'Solnest',
      'format': 1,
      'entries': {'test.string': 123, 'test.bool': true},
    });
    final result = await make(store).restore(json);
    expect(result.ok, isFalse);
    expect(await store.readString('test.string'), 'keep');
    expect(await store.readBool('test.bool'), isFalse);
  });

  test('unknown keys are ignored', () async {
    final store = MemoryStore();
    final json = jsonEncode({
      'app': 'Solnest',
      'format': 1,
      'entries': {'test.string': 'new', 'unknown.key': 'x'},
    });
    final result = await make(store).restore(json);
    expect(result.ok, isTrue);
    expect(result.count, 1);
    expect(await store.readString('test.string'), 'new');
    expect(await store.readString('unknown.key'), isNull);
  });

  test('keys missing from the backup keep their value', () async {
    final store = MemoryStore();
    await store.writeBool('test.bool', true);
    final json = jsonEncode({
      'app': 'Solnest',
      'format': 1,
      'entries': {'test.string': 'new'},
    });
    final result = await make(store).restore(json);
    expect(result.ok, isTrue);
    expect(await store.readBool('test.bool'), isTrue);
  });

  test('an empty backup is rejected', () async {
    final json = jsonEncode({'app': 'Solnest', 'format': 1, 'entries': {}});
    expect((await make(MemoryStore()).restore(json)).ok, isFalse);
  });
}
