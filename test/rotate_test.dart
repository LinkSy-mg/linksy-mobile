import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/app/scope.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/features/device/device_screen.dart';
import 'package:linksy/l10n/app_localizations.dart';
import 'package:linksy/ui/sig.dart';

/// Turning a device's page sideways and back (mobile#33).
void main() {
  // A small phone, so both pages scroll upright; sideways it is wide enough
  // for the two panes.
  const upright = Size(1080, 1600);
  const sideways = Size(1600, 1080);

  // Wide, and tall enough that the page beside the pane has nothing to scroll.
  const roomy = Size(3000, 2800);

  // Past a phone's header, and reachable both ways.
  const place = 150.0;

  Future<LinksyController> pump(WidgetTester tester, String name) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.linksy/platform'),
      (call) async => call.method == 'shareGallery' ? true : null,
    );
    tester.view
      ..physicalSize = upright
      ..devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    final c = LinksyController(
      DemoNode(name: 'Test Phone', downloadDir: '/downloads'),
      ActivityStore(null),
    );
    await c.start();
    await tester.pump();
    final id = c.devices.firstWhere((v) => v.device.name == name).device.id;
    await tester.pumpWidget(
      LinksyScope(
        controller: c,
        child: MaterialApp(
          theme: buildTheme(Brightness.light),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DeviceScreen(deviceId: id),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    return c;
  }

  Future<void> finish(WidgetTester tester, LinksyController c) async {
    await tester.pumpWidget(const SizedBox());
    c.dispose();
    await tester.pump(const Duration(seconds: 6));
  }

  Future<void> turn(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  // The page's own scroll: the first one down the screen.
  ScrollPosition page(WidgetTester tester) => tester
      .stateList<ScrollableState>(find.byType(Scrollable))
      .firstWhere((s) => s.axisDirection == AxisDirection.down)
      .position;

  Future<void> scrollTo(WidgetTester tester, double offset) async {
    expect(page(tester).maxScrollExtent, greaterThanOrEqualTo(offset));
    page(tester).jumpTo(offset);
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final (kind, name) in [
    ('computer', 'Studio Desktop'),
    ('phone', 'Pixel of Sam'),
  ]) {
    testWidgets('a $kind\'s page turns sideways and back', (tester) async {
      final c = await pump(tester, name);
      for (var i = 0; i < 2; i++) {
        await turn(tester, sideways);
        expect(tester.takeException(), isNull, reason: 'sideways');
        await turn(tester, upright);
        expect(tester.takeException(), isNull, reason: 'upright again');
      }
      expect(find.byType(ErrorWidget), findsNothing);
      await finish(tester, c);
    });

    testWidgets('a $kind\'s page keeps its place through a turn', (
      tester,
    ) async {
      final c = await pump(tester, name);
      await scrollTo(tester, place);
      await turn(tester, sideways);
      expect(page(tester).pixels, place);
      await turn(tester, upright);
      expect(tester.takeException(), isNull);
      expect(page(tester).pixels, place);
      await finish(tester, c);
    });
  }

  // The bar at the top of a phone's page is solid only once its header has
  // scrolled away, also after a turn.
  double bar(WidgetTester tester) => tester
      .widget<AnimatedOpacity>(
        find.ancestor(
          of: find.byTooltip('Back'),
          matching: find.byType(AnimatedOpacity),
        ),
      )
      .opacity;

  testWidgets('a phone\'s top bar follows a scroll made sideways', (
    tester,
  ) async {
    final c = await pump(tester, 'Pixel of Sam');
    await scrollTo(tester, place);
    expect(bar(tester), 1);
    await turn(tester, sideways);
    await scrollTo(tester, 0);
    await turn(tester, upright);
    expect(page(tester).pixels, 0);
    expect(bar(tester), 0);
    await finish(tester, c);
  });

  testWidgets(
    'a phone\'s top bar clears when a turn leaves nothing to scroll',
    (tester) async {
      final c = await pump(tester, 'Pixel of Sam');
      await scrollTo(tester, place);
      expect(bar(tester), 1);
      await turn(tester, roomy);
      await tester.pump(const Duration(seconds: 1));
      expect(page(tester).pixels, 0);
      await turn(tester, upright);
      expect(page(tester).pixels, 0);
      expect(bar(tester), 0);
      await finish(tester, c);
    },
  );
}
