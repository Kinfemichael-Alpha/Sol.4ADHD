import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/decision/data/decision.dart';
import 'package:solnest/mini_apps/decision/data/decision_repository.dart';
import 'package:solnest/mini_apps/decision/logic/decision_controller.dart';
import 'package:solnest/mini_apps/decision/logic/decision_defaults.dart';

void main() {
  test('seeded defaults load and a saved favorite is kept', () async {
    final store = MemoryStore();
    final repo = DecisionRepository(store);
    await repo.save([
      const Decision(
        id: 'meal',
        question: "What's for lunch?",
        options: ['Soup', 'Salad'],
        usual: 'Soup',
      ),
    ]);

    final c = DecisionController(repo);
    await c.load();
    expect(c.items.length, decisionDefaults.length);
    final meal = c.items.firstWhere((item) => item.id == 'meal');
    expect(meal.options, ['Soup', 'Salad']);
    expect(meal.usual, 'Soup');
  });

  test('usual can be saved, persisted and removed', () async {
    final repo = DecisionRepository(MemoryStore());
    final c = DecisionController(repo);
    await c.load();

    await c.setUsual('outfit', 'Hoodie + joggers');
    var reload = DecisionController(repo);
    await reload.load();
    expect(
      reload.items.firstWhere((item) => item.id == 'outfit').usual,
      'Hoodie + joggers',
    );

    await reload.setUsual('outfit', null);
    final cleared = DecisionController(repo);
    await cleared.load();
    expect(cleared.items.firstWhere((item) => item.id == 'outfit').usual, isNull);
  });

  test('custom choices are capped at three options', () async {
    final repo = DecisionRepository(MemoryStore());
    final c = DecisionController(repo);
    await c.load();

    expect(await c.add(question: '   ', options: ['a', 'b']), isFalse);
    expect(
      await c.add(question: 'Snack?', options: ['a', 'b', 'c', 'd']),
      isTrue,
    );
    final reload = DecisionController(repo);
    await reload.load();
    expect(reload.items.last.question, 'Snack?');
    expect(reload.items.last.options, ['a', 'b', 'c']);
  });
}
