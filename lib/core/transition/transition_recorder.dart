import '../storage/key_value_store.dart';
import 'transition_repository.dart';
import 'transition_state.dart';

/// Marks that a block ended, so the app can show one next action.
Future<void> recordTimerFinished(KeyValueStore store) =>
    TransitionRepository(store).saveNext(
      TransitionState(title: 'Timer', step: '', at: DateTime.now()),
    );
