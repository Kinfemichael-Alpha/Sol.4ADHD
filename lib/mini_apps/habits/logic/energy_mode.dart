import '../data/habit.dart';

/// Line shown on a low-energy day. This is a self-report only.
const lowEnergyLine = 'Low-energy day: only the small steps are shown.';

/// Valid energy values: 1 low, 2 medium, 3 high. Anything else is not set.
int? cleanEnergy(int? value) =>
    value == 1 || value == 2 || value == 3 ? value : null;

/// Energy 1 shows only tiny steps. Energy 2 shows tiny and normal steps.
/// Energy 3 or not set shows all.
bool showsNormalSteps(int? energy) => cleanEnergy(energy) != 1;

bool isLowEnergy(int? energy) => cleanEnergy(energy) == 1;

/// Energy 1 keeps only habits that have a tiny step. Other levels keep all.
List<Habit> habitsForEnergy(List<Habit> habits, int? energy) =>
    isLowEnergy(energy)
        ? [for (final h in habits) if (h.tiny.trim().isNotEmpty) h]
        : habits;
