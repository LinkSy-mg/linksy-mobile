import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/core/models.dart';
import 'package:linksy/core/updates.dart';

/// A phone on the "sms" build, and what it told computers.
class _Node extends DemoNode {
  _Node() : super(name: 'Test Phone', downloadDir: '/d');

  final told = <List<String>>[];
  final sent = <(String, bool, String?)>[];
  final _events = StreamController<LinksyEvent>.broadcast();

  void tell(LinksyEvent e) => _events.add(e);

  @override
  Stream<LinksyEvent> get events => _events.stream;

  @override
  Future<void> setFeatures(List<String> features) async => told.add(features);

  @override
  Future<void> smsSent(
    String id,
    String clientId, {
    required bool ok,
    String? error,
  }) async => sent.add((clientId, ok, error));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final texted = <Map<Object?, Object?>>[];

  late _Node node;
  late LinksyController c;
  late DeviceInfo pc;

  setUp(() async {
    texted.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('app.linksy/platform'), (
          call,
        ) async {
          return switch (call.method) {
            'requestPermission' => true,
            'smsSend' => () {
              texted.add(call.arguments as Map);
              return {'ok': true};
            }(),
            _ => null,
          };
        });
    node = _Node();
    c = LinksyController(node, ActivityStore(null))..smsBuild = true;
    await c.start();
    // Android's side (prefs, folders) is read after start returns.
    await c.accessRead;
    await Future<void>.delayed(const Duration(milliseconds: 50));
    pc = (await node.devices())
        .firstWhere((v) => v.device.name == 'Studio Desktop')
        .device;
  });
  tearDown(() => c.dispose());

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  void ask(String id, {List<String> to = const ['+261340000000']}) => node.tell(
    SmsSendRequested(from: pc, clientId: id, to: to, text: 'Lunch?'),
  );

  test('texting is announced only while it is on', () async {
    expect(node.told.lastOrNull ?? const <String>[], isNot(contains('sms')));
    await c.setTextable(true);
    expect(node.told.last, contains('sms'));
    await c.setTextable(false);
    expect(node.told.last, isNot(contains('sms')));
  });

  test('off: nothing is sent, and nothing asked', () async {
    ask('a');
    await settle();
    expect(c.smsAsks, isEmpty);
    expect(texted, isEmpty);
    expect(node.sent.single.$2, isFalse);
  });

  test('a computer\'s text waits for a yes; no is not sent', () async {
    await c.setTextable(true);
    ask('a');
    await settle();
    expect(texted, isEmpty, reason: 'nothing goes before the user answers');
    expect(c.smsAsks.single.request.text, 'Lunch?');
    await c.answerSms(c.smsAsks.single, send: false);
    await settle();
    expect(texted, isEmpty);
    expect(node.sent.single.$2, isFalse);
    expect(node.sent.single.$3, isNotNull);
  });

  test('yes sends it; always lets that computer send without asking, until '
      'texting is turned off', () async {
    await c.setTextable(true);
    ask('a');
    await settle();
    await c.answerSms(c.smsAsks.single, send: true, always: true);
    await settle();
    expect(texted, hasLength(1));
    expect(node.sent.last, ('a', true, null));

    ask('b');
    await settle();
    expect(c.smsAsks, isEmpty);
    expect(texted, hasLength(2));

    await c.setTextable(false);
    await c.setTextable(true);
    ask('c');
    await settle();
    expect(c.smsAsks, hasLength(1), reason: 'turning off forgets it');
  });

  test('an sms build is offered only releases that have its files', () {
    const plain = AppRelease(
      version: '0.3.13',
      page: '',
      notes: '',
      assets: {'linksy-0.3.13.apk': 'x'},
    );
    expect(plain.hasSms, isFalse);
    const both = AppRelease(
      version: '0.3.13',
      page: '',
      notes: '',
      assets: {'linksy-0.3.13.apk': 'x', 'linksy-0.3.13-sms.apk': 'y'},
    );
    expect(both.hasSms, isTrue);
    // The sms build's version reads as a version: no suffix to trip on.
    expect(isNewer('0.3.13', '0.3.13'), isFalse);
  });
}
