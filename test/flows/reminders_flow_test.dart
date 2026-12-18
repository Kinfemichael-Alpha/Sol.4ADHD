import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'flow_harness.dart';

void main() {
  testWidgets('open Reminders, add one, then mark it Done', (tester) async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const notifications =
        MethodChannel('dexterous.com/flutter/local_notifications');
    const timezone = MethodChannel('flutter_timezone');
    messenger.setMockMethodCallHandler(notifications, (call) async {
      if (call.method == 'initialize') return true;
      if (call.method == 'areNotificationsEnabled') return true;
      if (call.method == 'canScheduleExactNotifications') return true;
      return null;
    });
    messenger.setMockMethodCallHandler(timezone, (call) async => 'UTC');
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    addTearDown(() {
      messenger.setMockMethodCallHandler(notifications, null);
      messenger.setMockMethodCallHandler(timezone, null);
    });

    await pumpFlowApp(tester);
    await skipWelcome(tester);
    await addFromLibrary(tester, 'Reminders');

    await tester.tap(find.text('Reminders'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('New reminder'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Call the bank');
    await tester.tap(find.text('In 1 hour'));
    await tester.pump();
    await tester.tap(find.text('Set reminder'));
    await tester.pumpAndSettle();

    expect(find.text('Call the bank'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Call the bank'), findsNothing);
  });
}
