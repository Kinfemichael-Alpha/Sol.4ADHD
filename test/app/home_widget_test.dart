import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/home_widget/widget_lines.dart';
import 'package:solnest/app/home_widget/widget_sync_listener.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/core/widget/home_widget_sink.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:flutter/widgets.dart';

class FakeSink implements HomeWidgetSink {
  final sent = <List<String>>[];

  @override
  Future<void> update(List<String> lines) async => sent.add(lines);
}

Reminder at(int id, DateTime due, {bool done = false, String text = 'Task'}) =>
    Reminder(id: id, text: '$text $id', due: due, done: done);

void main() {
  final now = DateTime(2026, 12, 18, 10, 30);

  test('nothing due gives the empty line', () {
    expect(widgetLines(const [], now), [widgetEmptyLine]);
    expect(
      widgetLines([at(1, DateTime(2026, 12, 19, 8))], now),
      [widgetEmptyLine],
    );
  });

  test('open reminders due today or earlier, soonest first', () {
    final lines = widgetLines([
      at(1, DateTime(2026, 12, 18, 15, 5)),
      at(2, DateTime(2026, 12, 17, 9)),
      at(3, DateTime(2026, 12, 18, 8), done: true),
    ], now);
    expect(lines, ['09:00  Task 2', '15:05  Task 1']);
  });

  test('long lists are cut with a count', () {
    final reminders = [
      for (var i = 0; i < 6; i++) at(i, DateTime(2026, 12, 18, 11 + i % 10)),
    ];
    final lines = widgetLines(reminders, now, max: 4);
    expect(lines.length, 5);
    expect(lines.last, '+2 more');
  });

  testWidgets('listener sends today lines to the sink on start', (tester) async {
    final store = MemoryStore();
    final due = DateTime.now().subtract(const Duration(minutes: 1));
    await ReminderRepository(store).save([at(1, due, text: 'Call Sam')]);
    final sink = FakeSink();

    await tester.pumpWidget(
      WidgetSyncListener(
        store: store,
        sink: sink,
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(),
        ),
      ),
    );
    await tester.pump();

    expect(sink.sent.length, 1);
    expect(sink.sent.first.single, endsWith('Call Sam 1'));
  });
}
