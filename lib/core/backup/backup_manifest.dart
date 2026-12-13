/// Describes one persisted value that a backup should include.
enum BackupEntryKind { string, bool, list }

class BackupEntry {
  const BackupEntry(this.key, this.kind);

  final String key;
  final BackupEntryKind kind;
}

class BackupManifest {
  const BackupManifest(this.entries, {this.schemaVersion = 1});

  final List<BackupEntry> entries;
  final int schemaVersion;
}
