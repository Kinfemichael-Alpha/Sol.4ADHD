import '../data/care_models.dart';

const careDefaults = <CareRoutine>[
  CareRoutine(id: 'water', kind: CareKind.water, name: 'Drink water', times: ['10:00', '14:00', '18:00']),
  CareRoutine(id: 'meal', kind: CareKind.meal, name: 'Eat a meal', times: ['09:00', '13:00', '19:00']),
  CareRoutine(id: 'meds', kind: CareKind.meds, name: 'Take meds', times: ['08:00']),
  CareRoutine(id: 'move', kind: CareKind.move, name: 'Move your body', times: ['17:00']),
  CareRoutine(id: 'sleep', kind: CareKind.sleep, name: 'Wind down for bed', times: ['22:30']),
];

List<CareRoutine> mergeDefaults(List<CareRoutine> saved) {
  final byId = {for (final r in saved) r.id: r};
  return [for (final d in careDefaults) byId[d.id] ?? d];
}
