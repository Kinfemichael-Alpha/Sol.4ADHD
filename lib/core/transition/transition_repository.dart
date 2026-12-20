import '../storage/key_value_store.dart';
import 'transition_state.dart';

class TransitionRepository {
  TransitionRepository(this._store);

  static const nextKey = 'transition.next_action';
  static const reentryKey = 'transition.reentry';

  final KeyValueStore _store;

  Future<TransitionState?> loadNext() async {
    await _store.refresh();
    return TransitionState.decode(await _store.readString(nextKey) ?? '');
  }

  Future<void> saveNext(TransitionState state) =>
      _store.writeString(nextKey, state.encode());

  Future<void> clearNext() => _store.writeString(nextKey, '');

  Future<TransitionState?> loadReentry() async {
    await _store.refresh();
    return TransitionState.decode(await _store.readString(reentryKey) ?? '');
  }

  Future<void> saveReentry(TransitionState state) =>
      _store.writeString(reentryKey, state.encode());

  Future<void> clearReentry() => _store.writeString(reentryKey, '');
}
