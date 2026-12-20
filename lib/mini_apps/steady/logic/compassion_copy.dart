import 'energy_rules.dart';

const lowDayLines = <String>[
  'A low-energy day is still a real day.',
  'One small action counts.',
  'Rest is allowed. Nothing is broken.',
  'You can start again at the next step.',
];

const okayDayLines = <String>[
  'Steady pace is a good pace.',
  'Good enough to start is enough.',
  'You do not have to finish to have started.',
];

const goodDayLines = <String>[
  'Use the energy, but keep it gentle.',
  'Small steps still add up.',
  'You can stop before you are tired.',
];

String compassionLine(EnergyMode mode, int seed) {
  final lines = switch (mode) {
    EnergyMode.low => lowDayLines,
    EnergyMode.okay => okayDayLines,
    EnergyMode.good => goodDayLines,
  };
  return lines[seed.abs() % lines.length];
}
