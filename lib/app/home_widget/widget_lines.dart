import '../../mini_apps/reminders/data/reminder.dart';

const widgetEmptyLine = 'Nothing due today';

/// The lines the home-screen widget shows: open reminders due today or
/// earlier, soonest first, at most [max] lines.
List<String> widgetLines(List<Reminder> reminders, DateTime now, {int max = 4}) {
  final endOfToday = DateTime(now.year, now.month, now.day + 1);
  final open = reminders
      .where((r) => !r.done && r.due.isBefore(endOfToday))
      .toList()
    ..sort((a, b) => a.due.compareTo(b.due));
  if (open.isEmpty) return const [widgetEmptyLine];
  final lines = [for (final r in open.take(max)) '${_clock(r.due)}  ${r.text}'];
  final more = open.length - max;
  return more > 0 ? [...lines, '+$more more'] : lines;
}

String _clock(DateTime time) =>
    '${time.hour.toString().padLeft(2, '0')}:'
    '${time.minute.toString().padLeft(2, '0')}';
