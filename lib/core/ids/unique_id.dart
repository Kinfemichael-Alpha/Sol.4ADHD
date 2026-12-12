/// Returns an id derived from [time] and [sequence] that is not in [used].
///
/// Records created within the same clock tick would otherwise share the same
/// millisecond-based id. Callers keep [sequence] increasing so repeated
/// additions stay unique even when the clock does not move.
int nextUniqueId(DateTime time, int sequence, Iterable<int> used) {
  final base = (time.millisecondsSinceEpoch ~/ 1000) % 200000000;
  final existing = used.toSet();
  var id = base + sequence;
  while (existing.contains(id)) {
    id++;
  }
  return id;
}
