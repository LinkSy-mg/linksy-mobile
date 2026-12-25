import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/core/linksy_node.dart';

class _Node extends DemoNode {
  _Node() : super(name: 'Test Phone', downloadDir: '/downloads');

  /// What the computer on the cable answers: nothing, or that it doesn't
  /// know this phone.
  String? answer;
  final dialed = <String>[];

  @override
  Future<void> connectAddress(String address) async {
    dialed.add(address);
    if (answer == 'not_paired') {
      throw const LinksyException('not paired', kind: 'not_paired');
    }
    // Nobody there: the dial waits until the app gives up on it.
    if (answer == null) await Completer<void>().future;
  }
}

void main() {
  /// The port of the bridge Android has open, if any.
  int? open;

  Future<void> settle(WidgetTester tester) => tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 20)),
  );

  /// The app gives up on a dial after 6 s, and tries again 2 s later.
  Future<void> wait(WidgetTester tester, int seconds) async {
    for (var i = 0; i < seconds; i++) {
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);
    }
  }

  /// Android opened a bridge on [port]: for a cable just plugged in, or to
  /// try a computer that said nothing once [again].
  Future<void> bridge(
    WidgetTester tester,
    int port, {
    bool again = false,
  }) async {
    open = port;
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'app.linksy/platform',
      const StandardMethodCodec().encodeMethodCall(
        MethodCall(again ? 'usbPortAgain' : 'usbPort', port),
      ),
      (_) {},
    );
    await settle(tester);
  }

  void test(
    String name,
    Future<void> Function(WidgetTester, _Node, List<UsbNews>) body,
  ) => testWidgets(name, (tester) async {
    open = null;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.linksy/platform'),
      (call) async => switch (call.method) {
        'prefs' => <String, String>{'onboarded': '1'},
        'usbPort' => open,
        _ => null,
      },
    );
    final node = _Node();
    final c = LinksyController(node, ActivityStore(null));
    await c.start();
    await settle(tester);
    final news = <UsbNews>[];
    final sub = c.usbNews.listen(news.add);
    await body(tester, node, news);
    unawaited(sub.cancel());
    c.dispose();
    await tester.pump(const Duration(seconds: 6));
  });

  test('a computer that says nothing is not offered for pairing', (
    tester,
    node,
    news,
  ) async {
    await bridge(tester, 4001);
    expect(news.whereType<UsbDialing>(), hasLength(1));
    // The bridge closed, having heard nothing.
    open = null;
    await wait(tester, 30);
    expect(node.dialed, ['127.0.0.1:4001']);
    expect(news.whereType<UsbPairOffer>(), isEmpty);
  });

  test('the next tries at it go without a word', (tester, node, news) async {
    await bridge(tester, 4001);
    open = null;
    await wait(tester, 10);
    news.clear();

    await bridge(tester, 4002, again: true);
    open = null;
    await wait(tester, 10);
    expect(node.dialed, ['127.0.0.1:4001', '127.0.0.1:4002']);
    expect(news, isEmpty);

    // The computer is back: that is said.
    node.answer = 'ok';
    await bridge(tester, 4003, again: true);
    expect(news.single, isA<UsbConnected>());
  });

  test('a computer that answers but is not paired is offered', (
    tester,
    node,
    news,
  ) async {
    node.answer = 'not_paired';
    await bridge(tester, 4001);
    expect(news.whereType<UsbPairOffer>().single.address, '127.0.0.1:4001');
  });

  test('a bridge that stays open is tried three times, then offered', (
    tester,
    node,
    news,
  ) async {
    await bridge(tester, 4001);
    await wait(tester, 30);
    expect(node.dialed, hasLength(3));
    expect(news.whereType<UsbPairOffer>(), hasLength(1));
  });
}
