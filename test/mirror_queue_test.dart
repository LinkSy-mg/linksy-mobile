import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/app/mirror_queue.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/core/linksy_node.dart';
import 'package:linksy/core/models.dart';

DeviceView _computer(String id, {bool connected = false}) => DeviceView(
  device: DeviceInfo(id: id, name: id, kind: DeviceKind.desktop, os: 'linux'),
  trusted: true,
  connected: connected,
  nearby: false,
);

class _Node extends DemoNode {
  _Node() : super(name: 'Test Phone', downloadDir: '/downloads');

  /// Computers that don't answer, and why.
  final down = <String, String>{'desk': 'unreachable'};
  final up = <String>{};

  /// What went out, and what was tried: `desk+k`, `desk-k`, `desk-k kept`.
  final got = <String>[];
  final tried = <String>[];
  final calls = <String>[];
  final sent = StreamController<LinksyEvent>.broadcast();

  /// Holds the next post until it's completed.
  Completer<void>? hold;

  @override
  Stream<LinksyEvent> get events => sent.stream;

  @override
  Future<List<DeviceView>> devices() async => [
    _computer('desk', connected: up.contains('desk')),
    _computer('laptop', connected: true),
  ];

  Future<void> _send(String id, String what) async {
    tried.add(what);
    final held = hold;
    hold = null;
    await held?.future;
    final why = down[id];
    if (why != null) throw LinksyException(why, kind: why);
    got.add(what);
  }

  @override
  Future<void> postNotification(String id, Map<String, Object?> notification) =>
      _send(id, '$id+${notification['key']}${notification['v'] ?? ''}');

  @override
  Future<void> removeNotification(
    String id,
    String key, {
    bool replyKept = false,
  }) => _send(id, '$id-$key${replyKept ? ' kept' : ''}');

  @override
  Future<void> sendCallState(String id, String state) async {
    calls.add(id);
    if (down.containsKey(id)) throw const LinksyException('unreachable');
  }

  /// The computer is back, and says so.
  void connect(String id) {
    down.remove(id);
    up.add(id);
    sent.add(Connected(id));
  }
}

void main() {
  Future<void> settle(WidgetTester tester) => tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 20)),
  );

  Future<void> platform(
    WidgetTester tester,
    String method,
    Object arguments,
  ) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'app.linksy/platform',
      const StandardMethodCodec().encodeMethodCall(
        MethodCall(method, arguments),
      ),
      (_) {},
    );
    await settle(tester);
  }

  Future<void> notice(WidgetTester tester, String key, [String? v]) =>
      platform(tester, 'phoneNotification', {'key': key, 'v': ?v});

  Future<void> gone(WidgetTester tester, String key, {bool kept = false}) =>
      platform(tester, 'phoneNotificationGone', {'key': key, 'kept': kept});

  /// What went to the computer that was away, in order.
  List<String> desk(_Node node) => [
    for (final g in node.got)
      if (g.startsWith('desk')) g,
  ];

  void test(
    String name,
    Future<void> Function(WidgetTester, _Node, LinksyController) body,
  ) => testWidgets(name, (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.linksy/platform'),
      (call) async => switch (call.method) {
        'prefs' => {'onboarded': '1'},
        'notificationAccess' => true,
        _ => null,
      },
    );
    final node = _Node();
    final c = LinksyController(node, ActivityStore(null));
    await c.start();
    await c.refresh();
    await settle(tester);
    await body(tester, node, c);
    c.dispose();
    await tester.pump(const Duration(seconds: 6));
  });

  test('a computer left alone for a minute still gets notifications', (
    tester,
    node,
    c,
  ) async {
    await platform(tester, 'callState', 'ringing');
    expect(node.calls, ['desk', 'laptop']);
    // Resting: the next call state leaves it out.
    await platform(tester, 'callState', 'idle');
    expect(node.calls, ['desk', 'laptop', 'laptop']);
    await notice(tester, 'a');
    expect(node.tried, ['desk+a', 'laptop+a']);
  });

  test('one that doesn\'t go puts no computer to rest', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await notice(tester, 'b');
    expect(node.tried.where((t) => t.startsWith('desk')), [
      'desk+a',
      'desk+a',
    ], reason: 'the oldest goes first, each time');
    await platform(tester, 'callState', 'ringing');
    expect(node.calls, ['desk', 'laptop']);
  });

  test('what didn\'t go waits, and goes in order when it connects', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await notice(tester, 'b');
    await notice(tester, 'c');
    expect(desk(node), isEmpty);
    expect(c.mirrorQueue.waiting('desk'), 3);
    expect(node.got, ['laptop+a', 'laptop+b', 'laptop+c']);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+a', 'desk+b', 'desk+c']);
    expect(c.mirrorQueue.waiting('desk'), 0);
  });

  test('it is tried once more a few seconds later', (tester, node, c) async {
    await notice(tester, 'a');
    expect(node.tried, ['desk+a', 'laptop+a']);
    node.down.clear();
    await tester.pump(mirrorRetryAfter);
    await settle(tester);
    expect(desk(node), ['desk+a']);
  });

  test('once more, not for ever', (tester, node, c) async {
    await notice(tester, 'a');
    await tester.pump(mirrorRetryAfter);
    await settle(tester);
    await tester.pump(mirrorRetryAfter * 4);
    await settle(tester);
    expect(node.tried.where((t) => t == 'desk+a'), hasLength(2));
    expect(c.mirrorQueue.waiting('desk'), 1);
  });

  test('a newer one with the same key takes its place', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a', '1');
    await notice(tester, 'b');
    await notice(tester, 'a', '2');
    expect(c.mirrorQueue.waiting('desk'), 2);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+b', 'desk+a2']);
  });

  test('gone on the phone before it went: never sent, nor its going', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await notice(tester, 'b');
    await gone(tester, 'a');
    expect(c.mirrorQueue.waiting('desk'), 1);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+b']);
    expect(node.got, contains('laptop-a'));
  });

  test('gone while it was being sent: its going follows it', (
    tester,
    node,
    c,
  ) async {
    node.down.clear();
    final hold = node.hold = Completer<void>();
    await notice(tester, 'a');
    await gone(tester, 'a', kept: true);
    expect(desk(node), isEmpty);
    hold.complete();
    await settle(tester);
    expect(desk(node), ['desk+a', 'desk-a kept']);
  });

  test('one that was there all along still goes away', (tester, node, c) async {
    node.down.clear();
    await notice(tester, 'a');
    await gone(tester, 'a');
    expect(desk(node), ['desk+a', 'desk-a']);
  });

  test('after two minutes it is no longer worth sending', (
    tester,
    node,
    c,
  ) async {
    var now = DateTime(2026, 12, 24, 10);
    c.mirrorQueue.now = () => now;
    await notice(tester, 'a');
    now = now.add(const Duration(seconds: 90));
    await notice(tester, 'b');
    now = now.add(const Duration(seconds: 31));
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+b']);
  });

  test('no more than twenty wait, the newest ones', (tester, node, c) async {
    for (var i = 0; i < mirrorKept + 3; i++) {
      await notice(tester, 'k$i');
    }
    expect(c.mirrorQueue.waiting('desk'), mirrorKept);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), [for (var i = 3; i < mirrorKept + 3; i++) 'desk+k$i']);
  });

  test('one the core refuses as it is doesn\'t hold up the rest', (
    tester,
    node,
    c,
  ) async {
    node.down['desk'] = 'invalid';
    await notice(tester, 'a');
    expect(c.mirrorQueue.waiting('desk'), 0);
    node.down.clear();
    await notice(tester, 'b');
    expect(desk(node), ['desk+b']);
  });

  test('a link that broke gets one more try, a notification that can\'t go '
      'none after that', (tester, node, c) async {
    node.down['desk'] = 'other';
    await notice(tester, 'a');
    expect(c.mirrorQueue.waiting('desk'), 1);
    await notice(tester, 'b');
    expect(node.tried.where((t) => t.startsWith('desk')), [
      'desk+a',
      'desk+a',
      'desk+b',
    ]);
    expect(c.mirrorQueue.waiting('desk'), 1);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+b']);
  });

  test('turned off, what waited is dropped', (tester, node, c) async {
    await notice(tester, 'a');
    await c.setPhoneNotifications(false);
    expect(c.mirrorQueue.waiting('desk'), 0);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), isEmpty);
  });
}
