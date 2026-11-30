import 'package:flutter/material.dart';

import '../../app/scope.dart';
import '../../core/models.dart';
import '../../ui/components.dart';
import '../../ui/l10n.dart';
import '../../ui/sig.dart';

/// A computer wants this phone to send a text: who to, what, and from which
/// computer. Nothing goes until the user says Send.
class SmsAskDialog extends StatefulWidget {
  const SmsAskDialog({super.key, required this.ask});

  final SmsAsk ask;

  @override
  State<SmsAskDialog> createState() => _SmsAskDialogState();
}

class _SmsAskDialogState extends State<SmsAskDialog> {
  bool _always = false;

  void _answer(bool send) {
    LinksyScope.read(context)
        .answerSms(widget.ask, send: send, always: send && _always);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = Sig.of(context);
    final l = context.l10n;
    final r = widget.ask.request;
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(
              child: IconCircle(
                icon: Ph.chatCircleText,
                color: Sig.blue,
                size: 64,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l.smsAskTitle(r.from.name),
              textAlign: TextAlign.center,
              style: sora(21, color: s.ink, height: 1.2),
            ),
            const SizedBox(height: 14),
            Text(
              l.smsAskTo(r.to.join(', ')),
              style: TextStyle(color: s.muted, fontSize: 13.5),
            ),
            const SizedBox(height: 6),
            Container(
              constraints: const BoxConstraints(maxHeight: 180),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: s.raised,
                borderRadius: BorderRadius.circular(Radii.md),
              ),
              child: SingleChildScrollView(
                child: Text(
                  r.text,
                  style: TextStyle(color: s.ink, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              value: _always,
              onChanged: (v) => setState(() => _always = v ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                l.smsAskAlways(r.from.name),
                style: TextStyle(color: s.ink, fontSize: 14),
              ),
            ),
            const SizedBox(height: 8),
            SigButton(
              label: l.smsAskSend,
              expand: true,
              onTap: () => _answer(true),
            ),
            SigButton(
              label: l.smsAskDont,
              kind: SigButtonKind.quiet,
              expand: true,
              onTap: () => _answer(false),
            ),
          ],
        ),
      ),
    );
  }
}
