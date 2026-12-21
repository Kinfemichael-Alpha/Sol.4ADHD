enum EnergyMode { low, okay, good }

extension EnergyModeX on EnergyMode {
  String get label => switch (this) {
        EnergyMode.low => 'Low energy',
        EnergyMode.okay => 'Okay energy',
        EnergyMode.good => 'Good energy',
      };

  String get hint => switch (this) {
        EnergyMode.low => 'One small thing is enough today.',
        EnergyMode.okay => 'Two small things, no rush.',
        EnergyMode.good => 'A few things, gently.',
      };

  int get maxActions => switch (this) {
        EnergyMode.low => 1,
        EnergyMode.okay => 2,
        EnergyMode.good => 3,
      };
}

EnergyMode modeFor(int level) => switch (level) {
      1 => EnergyMode.low,
      2 => EnergyMode.okay,
      3 => EnergyMode.good,
      _ => EnergyMode.okay,
    };
