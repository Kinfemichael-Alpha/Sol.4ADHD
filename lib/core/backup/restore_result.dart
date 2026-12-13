enum RestoreStatus { restored, invalid }

class RestoreResult {
  const RestoreResult(this.status, {this.count = 0, this.message});

  final RestoreStatus status;
  final int count;
  final String? message;

  bool get ok => status == RestoreStatus.restored;
}
