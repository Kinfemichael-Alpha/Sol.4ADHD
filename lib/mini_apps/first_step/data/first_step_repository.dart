import '../../../core/storage/key_value_store.dart';
import '../../../core/storage/store_keys.dart';

class FirstStepSnapshot {
  const FirstStepSnapshot({
    this.task = '',
    this.steps = const [],
    this.index = 0,
    this.started = false,
  });

  final String task;
  final List<String> steps;
  final int index;
  final bool started;
}

class FirstStepRepository {
  FirstStepRepository(this._store);

  static const taskKey = 'first_step.task';
  static const stepsKey = 'first_step.steps';
  static const indexKey = 'first_step.index';
  static const startedKey = 'first_step.started';

  final KeyValueStore _store;

  Future<FirstStepSnapshot> load() async => FirstStepSnapshot(
        task: await _store.readString(taskKey) ?? '',
        steps: await _store.readList(stepsKey),
        index: int.tryParse(await _store.readString(indexKey) ?? '') ?? 0,
        started: await _store.readBool(startedKey),
      );

  Future<String?> takePendingTask() async {
    final text = await _store.readString(firstStepPendingKey) ?? '';
    if (text.isEmpty) return null;
    await _store.writeString(firstStepPendingKey, '');
    return text;
  }

  Future<void> save(FirstStepSnapshot snapshot) async {
    await _store.writeString(taskKey, snapshot.task);
    await _store.writeList(stepsKey, snapshot.steps);
    await _store.writeString(indexKey, '${snapshot.index}');
    await _store.writeBool(startedKey, snapshot.started);
  }
}
