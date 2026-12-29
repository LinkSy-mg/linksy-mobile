import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/activity.dart';
import 'app/app.dart';
import 'app/app_update.dart';
import 'app/linksy_controller.dart';
import 'app/platform.dart';
import 'core/demo_node.dart';
import 'core/linksy_node.dart';
import 'core/rust_node.dart';
import 'core/service_info.dart';
import 'core/updates.dart';
import 'ui/l10n.dart';

/// `--dart-define=LINKSY_DEMO=true` runs on made-up devices, for UI work.
const _demo = bool.fromEnvironment('LINKSY_DEMO');

/// What this phone does for computers (docs/protocol.md §4.10). Not `control`
/// (or `sms`, which the "sms" build announces while Texts on computers is on;
/// each needs a permission that gets sideloaded apps blocked at install), nor `media_state` or `clipboard_watch` (Android doesn't let apps
/// watch either in the background). `notifications` is added while they're
/// mirrored: Notification access, the one such permission the user chose to
/// give (Play Protect may stop the install over it).
const _features = [
  'files',
  'clipboard',
  'open_url',
  'battery',
  'ring',
  'media_remote',
  'call_state',
  'heartbeat',
  'import',
  'fs',
  'input',
  'screen',
  'display',
  'camera',
  'watch',
  'clipboard_file',
  'microphone',
  'picture',
  'locate',
  'deck_layout',
  'deck_stats',
  'deck_themes',
  'turn_on',
  'phone_controls',
  'preflight',
  'apps',
];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // A few device pictures and covers: Flutter's 100 MB default is far more
  // than the app shows at once (#3).
  PaintingBinding.instance.imageCache.maximumSizeBytes = 24 << 20;
  // Day and month names in every language the app speaks.
  await initializeDateFormatting();
  LinksyPlatform.edgeToEdge();

  final paths = (await LinksyPlatform.paths())!;
  final support = Directory(paths.support);
  final received = Directory('${paths.external ?? paths.support}/Received')
    ..createSync(recursive: true);
  final name = await LinksyPlatform.deviceName();
  // The "sms" build (the Play Protect APK) also shows notifications on
  // computers and texts for them.
  final smsBuild = await LinksyPlatform.smsBuild();

  final service = ServiceInfoStore(File('${support.path}/service.json'));

  final prefs = await LinksyPlatform.prefs();
  // Direct links (§4.17), unless turned off in Settings: a Wi-Fi Direct
  // group of its own for big transfers, or another phone's to join
  final direct = prefs['direct'] != 'off' && await LinksyPlatform.directHost();
  // This phone's notifications on its computers (§4.5), told at the start;
  // the controller tells them again when they're turned on or off.
  final access = await LinksyPlatform.notificationAccess();
  for (final MapEntry(:key, :value) in inboxDefaultPrefs(
    prefs,
    access: access,
  ).entries) {
    prefs[key] = value;
    await LinksyPlatform.setPref(key, value);
  }
  final notifications = prefs['phone_notifications'] != 'off' && access;

  final LinksyNode node;
  if (_demo) {
    node = DemoNode(name: name, downloadDir: received.path);
  } else {
    try {
      node = await RustNode.start(
        // Holds this phone's private key: app-private storage only.
        dataDir: '${support.path}/node',
        downloadDir: received.path,
        name: name,
        features: [
          ..._features,
          if (direct) ...['direct_host', 'direct_join', 'direct_group'],
          if (notifications) 'notifications',
        ],
        away: true,
        relay: service.cached()?.relay ?? defaultRelay,
      );
    } on Object catch (e) {
      // Before the controller knows the chosen language: the phone's own.
      useLocale(resolveLocale(null));
      runApp(StartupFailedApp(message: '$e'));
      return;
    }
  }

  final controller = LinksyController(
    node,
    ActivityStore(File('${support.path}/history.json')),
    service: service,
    dir: support,
    updates: _demo
        ? null
        : AppUpdate(
            UpdateChecker(File('${support.path}/releases.json')),
            Directory('${support.path}/updates'),
          ),
  );
  // The language and whether setup was done, before the first frame.
  controller.prefs = prefs;
  controller.locale.value = resolveLocale(controller.languageCode);
  useLocale(controller.locale.value);
  controller.themeMode.value = LinksyController.themeFrom(
    controller.prefs['theme'],
  );
  controller.reduceMotion.value = controller.prefs['motion'] == 'less';
  controller.smsBuild = smsBuild;
  controller.canMirror = smsBuild;
  await controller.start();
  runApp(LinksyApp(controller: controller));
}
