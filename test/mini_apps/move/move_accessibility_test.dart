import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/mini_app/app_scope.dart';
import 'package:solnest/core/mini_app/handoff_inbox.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/ui/screens/move_screen.dart';
import 'package:solnest/mini_apps/move/ui/screens/just_start_screen.dart';
import 'package:solnest/mini_apps/move/ui/screens/move_focus_screen.dart';
import 'package:solnest/mini_apps/move/ui/screens/work_together_screen.dart';
import 'package:solnest/mini_apps/move/ui/screens/move_form_tips_screen.dart';
import 'package:solnest/mini_apps/move/ui/widgets/work_together_timeline.dart';
import 'package:solnest/mini_apps/move/logic/work_together_session.dart';

Widget wrap(Widget child) => MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(size: Size(360, 640), textScaler: TextScaler.linear(2.0)),
        child: AppScope(
          store: MemoryStore(),
          inbox: HandoffInbox(),
          openMiniApp: (c, id) {},
          child: Scaffold(body: child),
        ),
      ),
    );

void main() {
  testWidgets('MoveScreen at scale 2.0', (tester) async {
    await tester.pumpWidget(wrap(const MoveScreen()));
    await tester.pumpAndSettle();
  });

  testWidgets('JustStartScreen at scale 2.0', (tester) async {
    await tester.pumpWidget(wrap(const JustStartScreen(onBack: _noop)));
    await tester.pumpAndSettle();
  });

  testWidgets('MoveFocusScreen at scale 2.0', (tester) async {
    await tester.pumpWidget(wrap(const MoveFocusScreen(onBack: _noop)));
    await tester.pumpAndSettle();
  });

  testWidgets('WorkTogetherScreen at scale 2.0', (tester) async {
    await tester.pumpWidget(wrap(const WorkTogetherScreen(onBack: _noop)));
    await tester.pumpAndSettle();
  });

  testWidgets('MoveFormTipsScreen at scale 2.0', (tester) async {
    await tester.pumpWidget(wrap(const MoveFormTipsScreen(onBack: _noop)));
    await tester.pumpAndSettle();
  });

  testWidgets('checkpoint semantics label', (tester) async {
    final session = WorkTogetherSession(clock: () => DateTime(2026, 12, 19, 10));
    session.start(minutes: 25);
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: WorkTogetherTimeline(
          session: session,
          ticked: const {15},
          onTick: (_) {},
          onStop: () {},
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('15 minutes, Halfway, ticked'), findsOneWidget);
    expect(find.bySemanticsLabel('5 minutes, Still on it?, not yet reached'), findsOneWidget);
    handle.dispose();
  });
}

void _noop() {}