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

  test('one that doesn\'t go keeps no other message from that computer', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await platform(tester, 'callState', 'ringing');
    expect(node.calls, ['desk', 'laptop']);
  });

  test('a burst for a computer that is away dials it once', (
    tester,
    node,
    c,
  ) async {
    for (final key in ['a', 'b', 'c', 'd', 'e']) {
      await notice(tester, key);
    }
    expect(node.tried.where((t) => t.startsWith('desk')), ['desk+a']);
    expect(c.mirrorQueue.resting('desk'), isTrue);
    expect(c.mirrorQueue.waiting('desk'), 5);
    expect(node.got, [for (final key in 'abcde'.split('')) 'laptop+$key']);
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
    expect(c.mirrorQueue.resting('desk'), isFalse);
  });

  test('it is dialed again when the rest is over, not before', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await notice(tester, 'b');
    node.down.clear();
    await tester.pump(mirrorRestFor - const Duration(seconds: 1));
    await settle(tester);
    expect(node.tried.where((t) => t.startsWith('desk')), ['desk+a']);
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    expect(desk(node), ['desk+a', 'desk+b']);
    expect(c.mirrorQueue.resting('desk'), isFalse);
  });

  test('still away, it is dialed once a rest while something waits', (
    tester,
    node,
    c,
  ) async {
    var now = DateTime(2026, 12, 24, 10);
    c.mirrorQueue.now = () => now;
    Future<void> rest() async {
      now = now.add(mirrorRestFor);
      await tester.pump(mirrorRestFor);
      await settle(tester);
    }

    int dials() => node.tried.where((t) => t.startsWith('desk')).length;

    await notice(tester, 'a');
    await rest();
    expect(dials(), 2);
    // Many more come: still one dial a rest.
    for (var i = 0; i < 6; i++) {
      await notice(tester, 'k$i');
    }
    expect(dials(), 2);
    await rest();
    expect(dials(), 3);
    // Nothing waits any more: no dial, and the rest is over.
    now = now.add(mirrorKeptFor);
    await rest();
    expect(dials(), 3);
    expect(c.mirrorQueue.waiting('desk'), 0);
    expect(c.mirrorQueue.resting('desk'), isFalse);
  });

  test('after a quiet while the first one dials at once', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await gone(tester, 'a');
    await tester.pump(mirrorRestFor);
    await settle(tester);
    expect(node.tried.where((t) => t.startsWith('desk')), ['desk+a']);
    await notice(tester, 'b');
    expect(node.tried.where((t) => t.startsWith('desk')), ['desk+a', 'desk+b']);
  });

  test('one that goes ends the rest at once', (tester, node, c) async {
    await notice(tester, 'a');
    expect(c.mirrorQueue.resting('desk'), isTrue);
    node.connect('desk');
    await settle(tester);
    expect(desk(node), ['desk+a']);
    // Gone again: the next one is dialed, the old rest doesn't hold it.
    node.down['desk'] = 'timeout';
    await notice(tester, 'b');
    expect(node.tried.where((t) => t.startsWith('desk')), [
      'desk+a',
      'desk+a',
      'desk+b',
    ]);
  });

  test('connected with nothing waiting, its rest is over too', (
    tester,
    node,
    c,
  ) async {
    await notice(tester, 'a');
    await gone(tester, 'a');
    node.connect('desk');
    await settle(tester);
    expect(c.mirrorQueue.resting('desk'), isFalse);
    await notice(tester, 'b');
    expect(desk(node), ['desk+b']);
  });

  test('a computer at rest is not dialed for one that went away either', (
    tester,
    node,
    c,
  ) async {
    node.down.clear();
    await notice(tester, 'a');
    node.down['desk'] = 'unreachable';
    await notice(tester, 'b');
    await gone(tester, 'a');
    expect(node.tried.where((t) => t.startsWith('desk')), ['desk+a', 'desk+b']);
    expect(node.got, contains('laptop-a'));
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

  test('a link that broke is tried again a few seconds later, with no rest', (
    tester,
    node,
    c,
  ) async {
    node.down['desk'] = 'other';
    await notice(tester, 'a');
    expect(c.mirrorQueue.resting('desk'), isFalse);
    node.down.clear();
    await tester.pump(mirrorRetryAfter);
    await settle(tester);
    expect(desk(node), ['desk+a']);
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
