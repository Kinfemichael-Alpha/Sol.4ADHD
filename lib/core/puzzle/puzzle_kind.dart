enum PuzzleKind {
  math('Math'),
  sequence('Number pattern'),
  memory('Memory'),
  scramble('Word scramble'),
  compare('Biggest answer'),
  tapOrder('Tap in order');

  const PuzzleKind(this.label);

  final String label;
}

const levelNames = ['Off', 'Very easy', 'Easy', 'Medium', 'Hard', 'Very hard'];

int clampLevel(int level) => level < 1 ? 1 : (level > 5 ? 5 : level);
