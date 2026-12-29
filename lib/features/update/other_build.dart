import 'package:flutter/material.dart';

import '../../app/app_update.dart';
import '../../app/platform.dart';
import '../../app/scope.dart';
import '../../ui/components.dart';
import '../../ui/l10n.dart';
import '../../ui/responsive.dart';
import '../../ui/sig.dart';

/// What to do when Play Protect refuses the APK.
const _help =
    'https://github.com/LinkSy-mg/linksy-mobile/blob/main/docs/install-with-adb.md';

/// The normal build can't show notifications on computers: why, and the
/// Play Protect APK (the "sms" build) installed over it with one tap.
/// [moved]: they worked before this update.
Future<void> showOtherBuild(BuildContext context, {bool moved = false}) =>
    showSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _OtherBuild(moved: moved),
    );

class _OtherBuild extends StatelessWidget {
  const _OtherBuild({required this.moved});

  final bool moved;

  @override
  Widget build(BuildContext context) {
    final c = LinksyScope.read(context);
    final u = c.updates;
    final s = Sig.of(context);
    final l = context.l10n;
    return ListenableBuilder(
      listenable: u,
      builder: (context, _) {
        final busy =
            u.phase == UpdatePhase.downloading ||
            u.phase == UpdatePhase.installing;
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  moved ? l.otherBuildMovedTitle : l.otherBuildTitle,
                  style: sora(24, color: s.ink),
                ),
                const SizedBox(height: 8),
                Text(
                  l.otherBuildBody,
                  style: TextStyle(color: s.muted, fontSize: 14.5, height: 1.4),
                ),
                if (u.phase == UpdatePhase.failed) ...[
                  const SizedBox(height: 12),
                  Text(switch (u.failure) {
                    'network' => l.updateFailedNetwork,
                    'bad_sum' || 'unlisted' => l.updateFailedCheck,
                    'allow' => l.otherBuildAllow,
                    final why => l.updateFailedInstall(why ?? ''),
                  }, style: TextStyle(color: s.red, fontSize: 13, height: 1.4)),
                ],
                const SizedBox(height: 22),
                SigButton(
                  label: switch (u.phase) {
                    UpdatePhase.downloading => l.updateDownloading(
                      '${(u.progress * 100).round()}',
                    ),
                    UpdatePhase.installing => l.updateInstalling,
                    _ => l.otherBuildInstall,
                  },
                  expand: true,
                  onTap: busy
                      ? null
                      : () async {
                          await c.setSwitchingBuild(true);
                          await u.switchToSms();
                        },
                ),
                const SizedBox(height: 10),
                SigButton(
                  label: l.otherBuildHelp,
                  kind: SigButtonKind.secondary,
                  expand: true,
                  onTap: () => LinksyPlatform.openUrl(_help),
                ),
                const SizedBox(height: 10),
                SigButton(
                  label: l.otherBuildKeep,
                  kind: SigButtonKind.quiet,
                  expand: true,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
