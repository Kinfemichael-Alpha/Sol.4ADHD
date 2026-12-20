import '../data/decision.dart';

const decisionDefaults = <Decision>[
  Decision(
    id: 'meal',
    question: "What's for lunch?",
    options: ['Sandwich', 'Rice bowl', 'Toast & eggs'],
    usual: 'Sandwich',
  ),
  Decision(
    id: 'outfit',
    question: 'What to wear?',
    options: ['T-shirt + jeans', 'Hoodie + joggers'],
    usual: 'T-shirt + jeans',
  ),
  Decision(
    id: 'first_step',
    question: 'Where to start?',
    options: ['Open the doc', 'Write one line', 'Send a message'],
    usual: 'Open the doc',
  ),
  Decision(
    id: 'routine',
    question: 'Usual wind-down?',
    options: ['Phone down', 'Brush teeth', 'Lay out clothes'],
    usual: 'Phone down',
  ),
  Decision(
    id: 'today',
    question: 'What matters today?',
    options: ['One must-do', 'One nice-to-do', 'One tiny step'],
    usual: 'One tiny step',
  ),
];

List<Decision> mergeDecisionDefaults(List<Decision> saved) {
  final byId = {for (final item in saved) item.id: item};
  final defaultsIds = {for (final item in decisionDefaults) item.id};
  return [
    for (final item in decisionDefaults) byId[item.id] ?? item,
    for (final item in saved)
      if (!defaultsIds.contains(item.id)) item,
  ];
}
