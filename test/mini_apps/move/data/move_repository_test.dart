import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_repository.dart';

void main() {
  test('history stores counts only under move.history', () async {
    final store = MemoryStore();
    final repository = MoveRepository(store);
    await repository.save(12);
    await repository.save(8);

    expect(await repository.load(), [12, 8]);
    expect(await store.readList(MoveRepository.key), ['12', '8']);
  });
}
