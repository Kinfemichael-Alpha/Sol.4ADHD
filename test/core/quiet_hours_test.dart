import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/settings/quiet_hours.dart';

void main() {
  const overnight = QuietHours(startMinutes: 22 * 60, endMinutes: 7 * 60);

  test('contains handles a window that crosses midnight', () {
    expect(overnight.contains(DateTime(2026, 12, 13, 23)), isTrue);
    expect(overnight.contains(DateTime(2026, 12, 13, 3)), isTrue);
    expect(overnight.contains(DateTime(2026, 12, 13, 7)), isFalse);
    expect(overnight.contains(DateTime(2026, 12, 13, 12)), isFalse);
  });

  test('contains handles a same-day window', () {
    const midday = QuietHours(startMinutes: 13 * 60, endMinutes: 14 * 60);
    expect(midday.contains(DateTime(2026, 12, 13, 13, 30)), isTrue);
    expect(midday.contains(DateTime(2026, 12, 13, 14)), isFalse);
  });

  test('a time inside the window is deferred to the end of quiet hours', () {
    expect(
      overnight.deferIfQuiet(DateTime(2026, 12, 13, 23)),
      DateTime(2026, 12, 14, 7),
    );
    expect(
      overnight.deferIfQuiet(DateTime(2026, 12, 13, 3)),
      DateTime(2026, 12, 13, 7),
    );
  });

  test('a time outside the window is unchanged', () {
    final t = DateTime(2026, 12, 13, 12);
    expect(overnight.deferIfQuiet(t), t);
  });
}
