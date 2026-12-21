import '../data/action_check.dart';

const finderDefaultChecks = <ActionCheck>[
  ActionCheck(id: 'door', label: 'Door locked'),
  ActionCheck(id: 'stove', label: 'Stove off'),
  ActionCheck(id: 'meds', label: 'Meds taken'),
  ActionCheck(id: 'keys', label: 'Keys put away'),
];

List<ActionCheck> mergeFinderDefaults(List<ActionCheck> saved) {
  final byId = {for (final check in saved) check.id: check};
  return [for (final item in finderDefaultChecks) byId[item.id] ?? item];
}
