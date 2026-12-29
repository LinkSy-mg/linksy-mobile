import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/activity.dart';
import 'package:linksy/app/app_update.dart';
import 'package:linksy/app/linksy_controller.dart';
import 'package:linksy/core/demo_node.dart';
import 'package:linksy/core/updates.dart';

/// GitHub's last answer, without the network.
class _Checker extends UpdateChecker {
  _Checker(super.cache, this.release);
  final AppRelease? release;
  @override
  AppRelease? cached() => release;
  @override
  Future<AppRelease?> refresh({bool force = false}) async => release;
}

AppRelease _release(String v, {required bool sms}) => AppRelease.newest(
  jsonEncode([
    {
      'tag_name': 'v$v',
      'assets': [
        for (final f in ['linksy-$v.apk', if (sms) 'linksy-$v-sms.apk'])
          {'name': f, 'browser_download_url': 'https://example.invalid/$f'},
      ],
    },
  ]),
)!;

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.linksy/platform'),
      (call) async => call.method == 'updatesAllowed' ? true : null,
    );
  });

  LinksyController controller(Map<String, String> prefs, {bool full = false}) =>
      LinksyController(
          DemoNode(name: 'Phone', downloadDir: '/d'),
          ActivityStore(null),
        )
        ..canMirror = full
        ..notificationAccess = true
        ..prefs = {'onboarded': '1', ...prefs};

  test('the normal build says once that notifications left', () async {
    final c = controller({'phone_notifications': 'on'});
    expect(c.mirroring, isFalse);
    expect(c.noticesMoved, isTrue);
    await c.noticesMovedShown();
    expect(c.noticesMoved, isFalse);
  });

  test('not to those who never used them, or turned them off', () {
    expect(controller({}).noticesMoved, isFalse);
    expect(
      controller({'phone_notifications': 'off', 'notification_asked': 'on'})
          .noticesMoved,
      isFalse,
    );
    expect(controller({'notification_asked': 'on'}).noticesMoved, isTrue);
  });

  test('the Play Protect APK mirrors, and knows it was switched to', () async {
    final c = controller({'phone_notifications': 'on'}, full: true);
    expect(c.mirroring, isTrue);
    expect(c.noticesMoved, isFalse);
    expect(c.switchedBuild, isFalse);
    await c.setSwitchingBuild(true);
    expect(c.switchedBuild, isTrue);
    await c.setSwitchingBuild(false);
    expect(c.switchedBuild, isFalse);
  });

  test('switching wants an sms APK of this version or later', () async {
    final dir = Directory.systemTemp.createTempSync('linksy_switch');
    addTearDown(() => dir.deleteSync(recursive: true));
    Future<String?> failure(AppRelease? r) async {
      final u = AppUpdate(_Checker(File('${dir.path}/r.json'), r), dir)
        ..installed = '0.4.0';
      await u.switchToSms();
      expect(u.phase, UpdatePhase.failed);
      return u.failure;
    }

    expect(await failure(null), 'network');
    expect(await failure(_release('0.4.0', sms: false)), 'network');
    expect(await failure(_release('0.3.13', sms: true)), 'network');
    // The same version is taken: it gets as far as the checksums, which this
    // release doesn't list.
    expect(await failure(_release('0.4.0', sms: true)), 'unlisted');
    expect(await failure(_release('0.4.1', sms: true)), 'unlisted');
  });
}
