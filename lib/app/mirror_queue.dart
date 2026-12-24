/// This phone's notifications on their way to its computers (docs/protocol.md
/// §4.5). One a computer couldn't take waits for it, a few at a time and not
/// for long: it's sent again a moment later, and when that computer connects,
/// oldest first. One that went away on the phone meanwhile is never sent.
library;

import 'dart:async';

import '../core/linksy_node.dart';

/// How many notifications wait for one computer, and for how long.
const mirrorKept = 20;
const mirrorKeptFor = Duration(minutes: 2);

/// A send that failed is tried once more this soon.
const mirrorRetryAfter = Duration(seconds: 5);

class _Queued {
  _Queued(this.key, this.body, this.at);

  final String key;
  final Map<String, Object?> body;
  final DateTime at;
  bool sending = false;

  /// It has had its second try.
  bool retried = false;

  /// It failed once for a reason that wasn't the computer being away.
  bool odd = false;

  /// It went away on the phone while it was being sent: its `reply_kept`.
  bool? gone;
}

class MirrorQueue {
  MirrorQueue({required this.post, required this.remove});

  /// Sends one to a computer, dialing it if it must; throws when it didn't go.
  final Future<void> Function(String id, Map<String, Object?> notification)
  post;
  final Future<void> Function(String id, String key, bool kept) remove;

  /// The time, for the two minutes; tests move it.
  DateTime Function() now = DateTime.now;

  final _waiting = <String, List<_Queued>>{};
  final _flushing = <String>{};
  final _retries = <String, Timer>{};

  /// How many wait for computer [id].
  int waiting(String id) => _waiting[id]?.length ?? 0;

  bool _old(_Queued n) => now().difference(n.at) > mirrorKeptFor;

  /// A notification for computer [id]: behind those already waiting for it,
  /// in place of an earlier one with its key.
  void posted(String id, Map<String, Object?> notification) {
    final key = notification['key'] as String? ?? '';
    final queue = _waiting.putIfAbsent(id, () => [])
      ..removeWhere((n) => !n.sending && (n.key == key || _old(n)))
      ..add(_Queued(key, notification, now()));
    if (queue.length > mirrorKept) {
      queue.removeAt(queue.first.sending ? 1 : 0);
    }
    flush(id);
  }

  /// The notification [key] is gone on the phone. One still waiting for
  /// computer [id] is dropped: that computer never showed it.
  void gone(String id, String key, {required bool kept}) {
    final queue = _waiting[id] ?? [];
    final before = queue.length;
    queue.removeWhere((n) => !n.sending && n.key == key);
    final sending = queue.where((n) => n.sending && n.key == key).firstOrNull;
    if (sending != null) {
      sending.gone = kept;
    } else if (queue.length == before) {
      remove(id, key, kept).catchError((Object _) {});
    }
  }

  /// Sends what waits for computer [id], oldest first, up to the first that
  /// doesn't go.
  Future<void> flush(String id) async {
    if (!_flushing.add(id)) return;
    _retries.remove(id)?.cancel();
    try {
      while (true) {
        final queue = _waiting[id];
        if (queue == null || queue.isEmpty) break;
        final n = queue.first;
        if (_old(n)) {
          queue.removeAt(0);
          continue;
        }
        n.sending = true;
        try {
          await post(id, n.body);
        } on Object catch (e) {
          n.sending = false;
          // Only a computer that isn't there is worth waiting for. A broken
          // link says `other` once; twice, it's the notification itself, and
          // it must not hold up the ones behind it.
          final kind = e is LinksyException ? e.kind : '';
          final away = kind == 'unreachable' || kind == 'timeout';
          final never = !away && (kind != 'other' || n.odd);
          n.odd = !away;
          if (never || n.gone != null) queue.remove(n);
          if (never) continue;
          if (queue.any((w) => !w.retried)) {
            _retries[id] = Timer(mirrorRetryAfter, () => _retry(id));
          }
          return;
        }
        queue.remove(n);
        final kept = n.gone;
        if (kept != null) {
          await remove(id, n.key, kept).catchError((Object _) {});
        }
      }
    } finally {
      _flushing.remove(id);
      if (_waiting[id]?.isEmpty ?? false) _waiting.remove(id);
    }
  }

  void _retry(String id) {
    _retries.remove(id);
    for (final n in _waiting[id] ?? const <_Queued>[]) {
      n.retried = true;
    }
    flush(id);
  }

  /// Computer [id] was forgotten.
  void forget(String id) {
    _retries.remove(id)?.cancel();
    _waiting.remove(id)?.clear();
  }

  /// Notifications no longer go to the computers.
  void clear() {
    for (final t in _retries.values) {
      t.cancel();
    }
    _retries.clear();
    for (final queue in _waiting.values) {
      queue.clear();
    }
    _waiting.clear();
  }
}
