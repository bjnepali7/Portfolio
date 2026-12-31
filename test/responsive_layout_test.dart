import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:portfolio_app/screens/home_page.dart';

void main() {
  testWidgets('portfolio fits common phone, tablet, and desktop sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    const sizes = [
      Size(240, 480),
      Size(280, 640),
      Size(320, 568),
      Size(390, 844),
      Size(568, 320),
      Size(600, 960),
      Size(768, 1024),
      Size(1024, 768),
      Size(1920, 1080),
    ];

    for (final size in sizes) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(
        MaterialApp(
          home: HomePage(
            internetCheck: () async => true,
            internetStatusChanges: () => const Stream<InternetStatus>.empty(),
          ),
        ),
      );
      await tester.pump();
      await tester.pumpAndSettle();

      expect(
        tester.takeException(),
        isNull,
        reason: 'Unexpected layout error at ${size.width}x${size.height}',
      );
      expect(find.text('Featured Projects'), findsOneWidget);
      expect(find.text("Let's Work Together"), findsOneWidget);

      if (size.width < 1100) {
        expect(find.byTooltip('Open navigation menu'), findsOneWidget);
      } else {
        expect(find.byTooltip('Open navigation menu'), findsNothing);
      }

      if (size.width < 420) {
        expect(find.byTooltip('Download CV'), findsOneWidget);
      } else {
        expect(find.text('Download CV'), findsOneWidget);
      }
    }
  });
}
