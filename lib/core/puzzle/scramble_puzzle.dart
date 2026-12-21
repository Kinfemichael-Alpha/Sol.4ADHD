import 'dart:math';

import 'puzzle.dart';
import 'puzzle_kind.dart';

const _words = {
  1: ['sun', 'cup', 'map', 'bed', 'fox', 'hat', 'pen', 'sky'],
  2: ['river', 'plant', 'bread', 'cloud', 'light', 'chair', 'happy', 'smile'],
  3: ['garden', 'window', 'pencil', 'bridge', 'orange', 'yellow', 'finger', 'silver'],
  4: ['kitchen', 'balance', 'journey', 'morning', 'blanket', 'package', 'curtain', 'weather'],
  5: ['absolute', 'calendar', 'building', 'practice', 'daylight', 'mountain', 'password', 'reminder'],
};

String scramble(String word, Random r) {
  final letters = word.split('');
  for (var tries = 0; tries < 20; tries++) {
    letters.shuffle(r);
    if (letters.join() != word) return letters.join();
  }
  return letters.reversed.join();
}

Puzzle scramblePuzzle(int level, Random r) {
  final list = _words[clampLevel(level)]!;
  final word = list[r.nextInt(list.length)];
  return Puzzle(
    kind: PuzzleKind.scramble,
    level: level,
    prompt: 'Unscramble the word',
    body: scramble(word, r).toUpperCase().split('').join(' '),
    answer: word,
  );
}
