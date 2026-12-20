class _Template {
  const _Template(this.words, this.steps);

  final List<String> words;
  final List<String> steps;
}

const _templates = [
  _Template(['clean', 'tidy', 'dish', 'laundry', 'room', 'vacuum'], [
    'Pick up one thing and put it where it belongs',
    'Set a 2-minute timer and clear one small spot',
  ]),
  _Template(['email', 'message', 'text', 'reply', 'call', 'write to'], [
    'Open the app or the draft',
    'Write just the first sentence',
  ]),
  _Template(['pay', 'bill', 'rent', 'tax', 'form', 'apply'], [
    'Find the bill, form or website',
    'Open it and read the first line',
  ]),
  _Template(['study', 'read', 'homework', 'exam', 'essay', 'report'], [
    'Open the book or the file',
    'Read or write one paragraph',
  ]),
  _Template(['cook', 'meal', 'dinner', 'lunch', 'breakfast', 'eat'], [
    'Get out one thing you need',
    'Put the pan or the plate on the counter',
  ]),
  _Template(['exercise', 'workout', 'run', 'walk', 'gym', 'stretch'], [
    'Put on your shoes',
    'Move for just 2 minutes',
  ]),
  _Template(['leave', 'go to', 'pack', 'bag'], [
    'Put your keys, wallet and phone together',
    'Stand by the door',
  ]),
];

/// Tiny starting steps from simple keyword rules. No AI, works offline.
List<String> suggestStepsFor(String task) {
  final lower = task.toLowerCase();
  for (final t in _templates) {
    if (t.words.any(lower.contains)) return t.steps;
  }
  return const [
    'Open or get out what you need',
    'Set a 2-minute timer and begin',
  ];
}
