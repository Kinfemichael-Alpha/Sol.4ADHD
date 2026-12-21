import '../../../core/storage/key_value_store.dart';
import 'energy_check_in.dart';
import 'tiny_action.dart';

class SteadyRepository {
  SteadyRepository(this._store);

  static const checkInsKey = 'steady.checkins';
  static const actionsKey = 'steady.actions';

  final KeyValueStore _store;

  Future<List<EnergyCheckIn>> loadCheckIns() async {
    await _store.refresh();
    return (await _store.readList(checkInsKey))
        .map(EnergyCheckIn.decode)
        .whereType<EnergyCheckIn>()
        .toList();
  }

  Future<void> saveCheckIns(List<EnergyCheckIn> items) => _store.writeList(
        checkInsKey,
        [for (final item in items) item.encode()],
      );

  Future<List<TinyAction>> loadActions() async {
    await _store.refresh();
    return (await _store.readList(actionsKey))
        .map(TinyAction.decode)
        .whereType<TinyAction>()
        .toList();
  }

  Future<void> saveActions(List<TinyAction> items) => _store.writeList(
        actionsKey,
        [for (final item in items) item.encode()],
      );
}
