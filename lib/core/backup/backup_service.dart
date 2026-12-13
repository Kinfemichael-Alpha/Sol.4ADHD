import 'dart:convert';

import '../storage/key_value_store.dart';
import 'backup_manifest.dart';
import 'restore_result.dart';

/// Copies a known set of [KeyValueStore] keys to JSON and back.
///
/// A restore validates every value before writing anything, so a bad paste
/// can never half-overwrite user data.
class BackupService {
  BackupService(this._store, this._manifest, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  static const appName = 'Solnest';
  static const formatVersion = 1;

  final KeyValueStore _store;
  final BackupManifest _manifest;
  final DateTime Function() _clock;

  Future<String> export() async {
    await _store.refresh();
    final entries = <String, Object>{};
    for (final entry in _manifest.entries) {
      switch (entry.kind) {
        case BackupEntryKind.string:
          final value = await _store.readString(entry.key);
          if (value != null) entries[entry.key] = value;
          break;
        case BackupEntryKind.bool:
          entries[entry.key] = await _store.readBool(entry.key);
          break;
        case BackupEntryKind.list:
          final value = await _store.readList(entry.key);
          if (value.isNotEmpty) entries[entry.key] = value;
          break;
      }
    }
    final payload = <String, Object>{
      'app': appName,
      'format': formatVersion,
      'schemaVersion': _manifest.schemaVersion,
      'exportedAt': _clock().toUtc().toIso8601String(),
      'entries': entries,
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<RestoreResult> restore(String raw) async {
    final data = _decode(raw);
    if (data == null) {
      return const RestoreResult(
        RestoreStatus.invalid,
        message: 'That is not a Solnest backup.',
      );
    }
    final entries = data['entries'];
    if (entries is! Map) {
      return const RestoreResult(
        RestoreStatus.invalid,
        message: 'The backup has no entries.',
      );
    }

    final writes = <String, Object>{};
    for (final entry in _manifest.entries) {
      if (!entries.containsKey(entry.key)) continue;
      final value = entries[entry.key];
      if (!_matches(entry.kind, value)) {
        return RestoreResult(
          RestoreStatus.invalid,
          message: 'The backup has a bad value for ${entry.key}.',
        );
      }
      writes[entry.key] = value;
    }
    if (writes.isEmpty) {
      return const RestoreResult(
        RestoreStatus.invalid,
        message: 'Nothing in the backup matches this app.',
      );
    }

    await _store.refresh();
    for (final write in writes.entries) {
      await _write(write.key, write.value);
    }
    return RestoreResult(RestoreStatus.restored, count: writes.length);
  }

  Map<String, dynamic>? _decode(String raw) {
    try {
      final data = jsonDecode(raw);
      if (data is! Map<String, dynamic>) return null;
      if (data['app'] != appName) return null;
      if (data['format'] != formatVersion) return null;
      return data;
    } catch (_) {
      return null;
    }
  }

  bool _matches(BackupEntryKind kind, Object? value) => switch (kind) {
        BackupEntryKind.string => value is String,
        BackupEntryKind.bool => value is bool,
        BackupEntryKind.list =>
          value is List && value.every((element) => element is String),
      };

  Future<void> _write(String key, Object value) async {
    if (value is String) {
      await _store.writeString(key, value);
    } else if (value is bool) {
      await _store.writeBool(key, value);
    } else if (value is List) {
      await _store.writeList(key, value.cast<String>());
    }
  }
}
