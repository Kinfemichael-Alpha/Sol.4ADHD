import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/visual_timer/logic/spoken_remaining.dart';

String say(int seconds) => spokenRemaining(Duration(seconds: seconds));

void main() {
  test('zero and negative mean time is up', () {
    expect(say(0), 'time is up');
    expect(say(-5), 'time is up');
  });

  test('under a minute', () {
    expect(say(1), 'less than a minute left');
    expect(say(59), 'less than a minute left');
  });

  test('one minute', () {
    expect(say(60), '1 minute left');
    expect(say(89), '1 minute left');
  });

  test('two to thirty minutes round to the nearest minute', () {
    expect(say(90), 'about 2 minutes left');
    expect(say(5 * 60), 'about 5 minutes left');
    expect(say(5 * 60 + 40), 'about 6 minutes left');
    expect(say(30 * 60), 'about 30 minutes left');
  });

  test('thirty-one to sixty minutes round to five', () {
    expect(say(31 * 60), 'about 30 minutes left');
    expect(say(43 * 60), 'about 45 minutes left');
    expect(say(58 * 60), 'about 60 minutes left');
    expect(say(60 * 60), 'about 60 minutes left');
  });

  test('over an hour', () {
    expect(say(60 * 60 + 1), 'more than an hour left');
    expect(say(2 * 3600), 'more than an hour left');
  });
}
