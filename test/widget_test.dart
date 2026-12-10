import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:outspotted/main.dart';

void main() {
  Future<void> pumpSite(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const OutSpottedSite());
    await tester.pump();
  }

  testWidgets('renders all sections on desktop', (tester) async {
    await pumpSite(tester, const Size(1360, 900));

    expect(find.text('Everything you need to plan the night'), findsOneWidget);
    expect(find.text('From couch to dance floor in three steps'), findsOneWidget);
    expect(find.text('Unlock the full experience'), findsOneWidget);
    expect(find.text('Your next night out starts here'), findsOneWidget);
    expect(find.text('Get the app'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pricing toggle switches to yearly prices', (tester) async {
    await pumpSite(tester, const Size(1360, 900));

    expect(find.text('R150 /month'), findsOneWidget);
    // Scroll to mid-screen so the sticky header doesn't cover the button.
    Scrollable.ensureVisible(tester.element(find.text('Yearly')), alignment: 0.5);
    await tester.pump();
    await tester.tap(find.text('Yearly'));
    // The live dot animates forever, so pump a fixed time instead of settling.
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('R1,500 /year'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile layout shows menu button without overflow', (tester) async {
    await pumpSite(tester, const Size(375, 800));

    expect(find.byTooltip('Open menu'), findsOneWidget);
    expect(find.text('Get the app'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
