import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/visual_timer/ui/widgets/wrap_up_notice.dart';

void main() {
  testWidgets('notice appears only near the end of a block', (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: WrapUpNotice(seconds: 300),
    ));
    expect(find.text('Wrap up in 5 minutes.'), findsOneWidget);

    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: WrapUpNotice(seconds: 120),
    ));
    expect(find.text('Wrap up in 2 minutes.'), findsOneWidget);

    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: WrapUpNotice(seconds: 90),
    ));
    expect(find.byType(WrapUpNotice), findsOneWidget);
    expect(find.textContaining('Wrap up in'), findsNothing);
  });
}
