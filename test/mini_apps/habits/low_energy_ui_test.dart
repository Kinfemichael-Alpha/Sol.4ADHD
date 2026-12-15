import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/energy_repository.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/energy_controller.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habits_list.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  Future<(HabitsController, LowEnergyController)> pumpList(
      WidgetTester tester) async {
    final store = MemoryStore();
    final habits =
        HabitsController(HabitRepository(store), clock: () => now);
    await habits.add('Read', tiny: 'Read 1 page');
    await habits.add('Walk');
    final energy =
        LowEnergyController(EnergyRepository(store), clock: () => now);
    await energy.load();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: HabitsList(controller: habits, energy: energy)),
    ));
    return (habits, energy);
  }

  testWidgets('not set shows all habits and no low-energy line',
      (tester) async {
    await pumpList(tester);
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Walk'), findsOneWidget);
    expect(find.text(lowEnergyLineText), findsNothing);
  });

  testWidgets('low energy shows the line and only tiny habits', (tester) async {
    final (_, energy) = await pumpList(tester);
    await energy.setEnergy(1);
    await tester.pumpAndSettle();

    expect(find.text(lowEnergyLineText), findsOneWidget);
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Walk'), findsNothing);
    expect(find.text('Done'), findsNothing);
    expect(find.text('Tiny done'), findsOneWidget);
  });

  testWidgets('tapping Low selects low energy', (tester) async {
    final (_, energy) = await pumpList(tester);
    await tester.tap(find.text('Low'));
    await tester.pumpAndSettle();

    expect(energy.today, 1);
    expect(find.text(lowEnergyLineText), findsOneWidget);
  });
}

const lowEnergyLineText = 'Low-energy day: only the small steps are shown.';
