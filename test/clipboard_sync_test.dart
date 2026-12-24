import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/core/linksy_node.dart';
import 'package:linksy/core/models.dart';

DeviceInfo _info(
  String id, {
  DeviceKind kind = DeviceKind.desktop,
  List<String> features = const [],
}) => DeviceInfo(id: id, name: id, kind: kind, os: 'linux', features: features);

class _Node extends DemoNode {
  _Node() : super(name: 'Test Phone', downloadDir: '/downloads');

  final sent = StreamController<LinksyEvent>.broadcast();

  /// Texts that reached a computer: `desk:hello`.
  final got = <String>[];

  /// Computers that don't answer.
  final down = <String>{};

  /// Computers out of the house: only the relay could reach them.
  final out = <String>{};

  /// Computers nothing reaches.
  final gone = <String>{};
  final paired = {'desk', 'laptop'};

  /// What the computers announce, and which of them were asked for what
  /// is copied on them.
  var features = const <String>[];
  final asked = <String>[];

  @override
  Stream<LinksyEvent> get events => sent.stream;

  @override
  Future<void> watchClipboard(String id, {required bool on}) async {
    if (on) asked.add(id);
  }

  @override
  Future<List<DeviceView>> devices() async => [
    for (final id in paired)
      DeviceView(
        device: _info(id, features: features),
        trusted: true,
        connected: !out.contains(id) && !gone.contains(id),
        nearby: false,
        awayUntil: gone.contains(id)
            ? null
            : DateTime.now().add(const Duration(days: 1)),
      ),
  ];

  @override
  Future<void> sendClipboard(String id, String text) async {
    if (down.contains(id)) {
      throw const LinksyException('unreachable', kind: 'unreachable');
    }
    got.add('$id:$text');
  }

  @override
  Future<void> forget(String id) async => paired.remove(id);

  void says(String id, {required bool on}) =>
      sent.add(ClipboardWatchChanged(from: _info(id), on: on));
}

/// The phone: what Android keeps, and its clipboard.
class _Phone {
  final prefs = <String, String>{'onboarded': '1'};
  Map<String, Object>? clip;
  String text = '';

  /// How often the clipboard's text was read, which Android tells the user.
  var reads = 0;

  /// Texts Linksy put on the clipboard.
  final put = <String>[];
  final toasts = <String>[];

  /// What the app has a snack bar for.
  final said = <LinksyEvent>[];
  var now = 1000;

  void copy(String copied, {bool sensitive = false, bool dated = true}) {
    now += 1000;
    clip = {'at': dated ? now : 0, 'text': true, 'sensitive': sensitive};
    text = copied;
    now += 1000;
  }
}

void main() {
  Future<void> settle(WidgetTester tester) => tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 20)),
  );

  /// Linksy comes to the front, and has the time to look at the clipboard.
  Future<void> front(WidgetTester tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(const Duration(milliseconds: 350));
    await settle(tester);
  }

  /// The Send clipboard tile read [text] and hands it over.
  Future<void> tile(WidgetTester tester, String text) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'app.linksy/platform',
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('sendCopied', text),
      ),
      (_) {},
    );
    await settle(tester);
  }

  /// A computer says what its switch says; time to act on it.
  Future<void> says(
    WidgetTester tester,
    _Node node,
    String id, {
    required bool on,
  }) async {
    node.says(id, on: on);
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 350));
    await settle(tester);
  }

  final running = <LinksyController>[];

  /// Linksy is closed.
  void stop(LinksyController c) {
    if (running.remove(c)) c.dispose();
  }

  Future<LinksyController> start(
    WidgetTester tester,
    _Node node,
    _Phone phone,
  ) async {
    final c = LinksyController(node, ActivityStore(null));
    running.add(c);
    c.clipClock = () => phone.now;
    await c.start();
    await c.refresh();
    await settle(tester);
    return c;
  }

  void test(
    String name,
    Future<void> Function(WidgetTester, _Node, _Phone, LinksyController) body,
  ) => testWidgets(name, (tester) async {
    final phone = _Phone();
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('app.linksy/platform'),
      (call) async {
        switch (call.method) {
          case 'prefs':
            return Map.of(phone.prefs);
          case 'setPref':
            final a = call.arguments as Map;
            final value = a['value'] as String?;
            if (value == null) {
              phone.prefs.remove(a['key']);
            } else {
              phone.prefs[a['key'] as String] = value;
            }
          case 'copied':
            return phone.clip;
          case 'copiedText':
            phone.reads++;
            return phone.text;
          case 'toast':
            phone.toasts.add(call.arguments as String);
        }
        return null;
      },
    );
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        final text = (call.arguments as Map)['text'] as String;
        phone.put.add(text);
        phone.copy(text);
      }
      return null;
    });
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    addTearDown(() => [...running].forEach(stop));
    final node = _Node();
    final c = await start(tester, node, phone);
    final sub = c.prompts.listen(phone.said.add);
    await body(tester, node, phone, c);
    unawaited(sub.cancel());
    [...running].forEach(stop);
    await tester.pump(const Duration(seconds: 6));
  });

  test('what a computer said is kept, and across a restart', (
    tester,
    node,
    phone,
    c,
  ) async {
    expect(c.syncsClipboard('desk'), isFalse);
    await says(tester, node, 'desk', on: true);
    expect(c.syncsClipboard('desk'), isTrue);
    expect(c.syncsClipboard('laptop'), isFalse);
    expect(phone.prefs['clip_sync.desk'], 'on');

    stop(c);
    final again = await start(tester, node, phone);
    expect(again.syncsClipboard('desk'), isTrue);
    await says(tester, node, 'desk', on: false);
    expect(again.syncsClipboard('desk'), isFalse);
    expect(phone.prefs.keys.where((k) => k.startsWith('clip_')), isEmpty);
  });

  test('forgotten or paired anew, its switch is off again', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    await says(tester, node, 'laptop', on: true);
    await c.forget('desk');
    await settle(tester);
    expect(c.syncsClipboard('desk'), isFalse);
    expect(phone.prefs.keys.where((k) => k.endsWith('.desk')), isEmpty);

    node.sent.add(Paired(_info('laptop')));
    await settle(tester);
    expect(c.syncsClipboard('laptop'), isFalse);
    expect(phone.prefs.keys.where((k) => k.startsWith('clip_')), isEmpty);
  });

  test('a phone that asks is not a computer with a switch', (
    tester,
    node,
    phone,
    c,
  ) async {
    node.sent.add(
      ClipboardWatchChanged(
        from: _info('desk', kind: DeviceKind.phone),
        on: true,
      ),
    );
    await settle(tester);
    expect(c.syncsClipboard('desk'), isFalse);
  });

  test('what is copied goes when Linksy comes to the front', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('hello');
    await front(tester);
    expect(node.got, ['desk:hello'], reason: 'the laptop\'s switch is off');
  });

  test('not twice, and not the same text copied again', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('hello');
    await front(tester);
    await front(tester);
    expect(node.got, ['desk:hello']);
    expect(phone.reads, 1, reason: 'what is not news is not read again');
    phone.copy('hello');
    await front(tester);
    expect(node.got, ['desk:hello']);
    phone.copy('hello again');
    await front(tester);
    expect(node.got, ['desk:hello', 'desk:hello again']);
  });

  test('what was there before the switch was on is not news', (
    tester,
    node,
    phone,
    c,
  ) async {
    phone.copy('old');
    await says(tester, node, 'desk', on: true);
    await front(tester);
    expect(node.got, isEmpty);
    expect(phone.reads, 0);
  });

  test('a clip marked secret stays, unread', (tester, node, phone, c) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('hunter2', sensitive: true);
    await front(tester);
    expect(node.got, isEmpty);
    expect(phone.reads, 0);
    phone.copy('not a secret');
    await front(tester);
    expect(node.got, ['desk:not a secret']);
  });

  test('nothing empty, nothing over the limit, nothing that is not text', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('');
    await front(tester);
    phone.copy('x' * (maxClipboardBytes + 1));
    await front(tester);
    phone.copy('a picture');
    phone.clip = {...phone.clip!, 'text': false};
    await front(tester);
    expect(node.got, isEmpty);
    phone.copy('x' * maxClipboardBytes);
    await front(tester);
    expect(node.got, hasLength(1));
  });

  test('its text lands without a word, and is not sent back or on', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    await says(tester, node, 'laptop', on: true);
    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'from desk'));
    await settle(tester);
    expect(phone.put, ['from desk']);
    expect(phone.said.whereType<ClipboardReceived>(), isEmpty);

    await front(tester);
    expect(node.got, isEmpty, reason: 'not back to it, nor on to the laptop');
    expect(phone.reads, 0);

    phone.copy('from the phone');
    await front(tester);
    expect(
      node.got,
      unorderedEquals(['desk:from the phone', 'laptop:from the phone']),
    );
  });

  test('the same text copied here after it came is not sent back', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'same'));
    await settle(tester);
    phone.copy('same');
    await front(tester);
    expect(node.got, isEmpty);
  });

  test('a computer whose switch is off still gets a word said', (
    tester,
    node,
    phone,
    c,
  ) async {
    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'one'));
    await settle(tester);
    expect(phone.put, ['one']);
    expect(phone.said.whereType<ClipboardReceived>(), hasLength(1));
  });

  test('the phone\'s own ask is only an ask to a computer with the switch', (
    tester,
    node,
    phone,
    c,
  ) async {
    await c.setClipboardWatch('desk', true);
    await c.setClipboardWatch('laptop', true);
    node.features = ['clipboard', 'clipboard_watch', 'clipboard_sync'];
    await c.refresh();
    node.sent
      ..add(const Connected('desk'))
      ..add(const Connected('laptop'));
    await settle(tester);
    expect(node.asked, unorderedEquals(['desk', 'laptop']));
    await says(tester, node, 'laptop', on: true);

    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'one'));
    node.sent.add(ClipboardReceived(from: _info('laptop'), text: 'two'));
    await settle(tester);
    expect(
      [for (final e in phone.said.whereType<ClipboardReceived>()) e.from.id],
      ['desk'],
      reason: 'the desk\'s switch is off: it sent that by hand',
    );
  });

  test('in sync, the timeline keeps one clipboard entry current', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'one'));
    await settle(tester);
    phone.copy('two');
    await front(tester);
    node.sent.add(ClipboardReceived(from: _info('desk'), text: 'three'));
    await settle(tester);
    final entries = c.activityFor('desk');
    expect(entries, hasLength(1));
    expect(entries.single.text, 'three');
  });

  test('a computer that says so while Linksy is in front gets it then', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    await says(tester, node, 'laptop', on: true);
    await front(tester);
    phone.copy('while open');
    // It connects again, and says its switch is on as it does each time.
    await says(tester, node, 'desk', on: true);
    expect(node.got, ['desk:while open']);
  });

  test('what did not go is news again', (tester, node, phone, c) async {
    await says(tester, node, 'desk', on: true);
    node.down.add('desk');
    phone.copy('hello');
    await front(tester);
    expect(node.got, isEmpty);
    node.down.clear();
    await front(tester);
    expect(node.got, ['desk:hello']);
  });

  test('a computer out of the house is not dialed for a copy', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    node.out.add('desk');
    await c.refresh();
    phone.copy('hello');
    await front(tester);
    expect(node.got, isEmpty);
    expect(phone.reads, 0);
    // Back, it says its switch is on, and gets what it missed.
    node.out.clear();
    await c.refresh();
    await says(tester, node, 'desk', on: true);
    expect(node.got, ['desk:hello']);
  });

  test('after a restart, only what was copied since goes', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('before');
    await front(tester);
    stop(c);

    await start(tester, node, phone);
    await front(tester);
    expect(node.got, ['desk:before']);
    phone.copy('after');
    await front(tester);
    expect(node.got, ['desk:before', 'desk:after']);
  });

  test('text sent by hand is the newest it has', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('on the clipboard');
    // Copy to Computer, over other text.
    expect(await c.sendText('desk', 'picked'), isNull);
    await front(tester);
    expect(node.got, ['desk:picked'], reason: 'nothing older after it');
  });

  test('the tile sends to the computers in sync, and Android says so', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('from any app');
    await tile(tester, 'from any app');
    expect(node.got, ['desk:from any app']);
    expect(phone.toasts, ['Copied to desk']);
    await front(tester);
    expect(node.got, hasLength(1), reason: 'not again when Linksy opens');
  });

  test('the tile leaves out a computer out of reach while another is there, '
      'and says so when none is', (tester, node, phone, c) async {
    await says(tester, node, 'desk', on: true);
    await says(tester, node, 'laptop', on: true);
    node.gone.add('desk');
    node.down.add('desk');
    await c.refresh();
    await tile(tester, 'one');
    expect(node.got, ['laptop:one']);
    expect(phone.toasts, ['Copied to laptop']);

    node.gone.add('laptop');
    node.down.add('laptop');
    await c.refresh();
    phone.toasts.clear();
    await tile(tester, 'two');
    expect(node.got, ['laptop:one']);
    expect(phone.toasts, hasLength(2), reason: 'why it went to neither');
  });

  test('the tile says so when the computer in sync is no longer paired', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    node.paired.clear();
    await c.refresh();
    await tile(tester, 'one');
    expect(node.got, isEmpty);
    expect(phone.toasts, [contains('Pair a computer')]);
  });

  test('Send what you copy still reaches a computer without a switch', (
    tester,
    node,
    phone,
    c,
  ) async {
    phone.copy('there already');
    await c.setSendsCopied(true);
    await settle(tester);
    await front(tester);
    expect(node.got, isEmpty, reason: 'copied before it was turned on');
    phone.copy('first');
    await front(tester);
    expect(node.got, unorderedEquals(['desk:first', 'laptop:first']));
  });

  test('Send what you copy, on since an earlier version: what is there at '
      'the first look is not sent', (tester, node, phone, c) async {
    stop(c);
    phone.prefs['send_copied'] = 'on';
    phone.copy('from before');
    await start(tester, node, phone);
    await front(tester);
    expect(node.got, isEmpty);
    phone.copy('new');
    await front(tester);
    expect(node.got, unorderedEquals(['desk:new', 'laptop:new']));
  });

  test('where Android does not date a copy, the first look is not sent', (
    tester,
    node,
    phone,
    c,
  ) async {
    await says(tester, node, 'desk', on: true);
    phone.copy('there already', dated: false);
    await front(tester);
    expect(node.got, isEmpty);
    phone.copy('new', dated: false);
    await front(tester);
    await front(tester);
    expect(node.got, ['desk:new']);
  });
}
