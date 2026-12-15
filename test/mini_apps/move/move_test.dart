import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_repository.dart';
import 'package:solnest/mini_apps/move/logic/move_controller.dart';
import 'package:solnest/mini_apps/move/logic/move_session.dart';

void main() {
  test('session reaches finished and stores count', () async {
    final store = MemoryStore();
    final controller = MoveController(MoveRepository(store));
    await controller.load();
    await controller.setGoal(2);
    await controller.start();
    controller.increment();
    controller.increment();
    await controller.finish();

    expect(controller.session.status, MoveSessionStatus.finished);
    expect(controller.history, [2]);
  });
}
