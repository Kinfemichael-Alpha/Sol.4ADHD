import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/steady/logic/compassion_copy.dart';
import 'package:solnest/mini_apps/steady/logic/energy_rules.dart';
import 'package:solnest/mini_apps/steady/logic/reset_guide.dart';

void main() {
  test('energy level maps to a smaller plan', () {
    expect(modeFor(1), EnergyMode.low);
    expect(modeFor(2), EnergyMode.okay);
    expect(modeFor(3), EnergyMode.good);
    expect(modeFor(0), EnergyMode.okay);
    expect(EnergyMode.low.maxActions, 1);
    expect(EnergyMode.okay.maxActions, 2);
    expect(EnergyMode.good.maxActions, 3);
  });

  test('compassion copy is neutral and stable', () {
    final first = compassionLine(EnergyMode.low, 0);
    expect(first, lowDayLines.first);
    expect(compassionLine(EnergyMode.low, 0), first);
    expect(first, isNot(contains('streak')));
    expect(first, isNot(contains('failed')));
  });

  test('60-second reset cue changes by phase', () {
    expect(resetCue(60), 'Breathe in...');
    expect(resetCue(45), 'Breathe in...');
    expect(resetCue(30), 'Breathe out...');
    expect(resetCue(10), 'Notice your feet on the floor.');
    expect(resetCue(0), contains('tiny action'));
    expect(clockText(5), '0:05');
  });
}
