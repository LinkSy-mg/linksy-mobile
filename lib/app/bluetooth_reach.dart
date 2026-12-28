/// Reaching the user's computers over Bluetooth when no network is shared
/// (docs/protocol.md §4.30): which bonded computer to try, and when. Android's
/// half is BluetoothLink.kt; the core keeps Bluetooth below every other link,
/// so Wi-Fi or the cable take over by themselves, and this lets go of it then.
library;

import 'dart:async';

import '../core/models.dart';

/// Waits between rounds while a computer is out of reach. A round asks each
/// bonded computer once, which takes the radio a few seconds.
const bluetoothWaits = [
  Duration(seconds: 30),
  Duration(minutes: 1),
  Duration(minutes: 2),
  Duration(minutes: 5),
];

/// How long the computer behind a bridge has to answer.
const bluetoothDialFor = Duration(seconds: 10);

enum BluetoothDialed {
  /// Connected through the bridge.
  ok,

  /// Nobody answered.
  failed,

  /// A computer this phone isn't paired with in Linksy.
  stranger,
}

class BluetoothReach {
  BluetoothReach({
    required this.computers,
    required this.onNetwork,
    required this.addresses,
    required this.known,
    required this.learned,
    required this.open,
    required this.close,
    required this.dial,
  });

  /// The user's computers as they are now.
  final List<DeviceView> Function() computers;

  /// This phone is on a network a computer can share. Without one, a computer
  /// still listed as nearby was seen on the network just left: the core drops
  /// it only when its announcement runs out, a minute or two later.
  final bool Function() onNetwork;

  /// The Bluetooth addresses of the bonded devices that can be a computer.
  final Future<List<String>> Function() addresses;

  /// The address computer [id] had the last time, if ever.
  final String? Function(String id) known;
  final void Function(String id, String address) learned;

  /// Connects to the computer at an address: the bridge's port, or null.
  final Future<int?> Function(String address) open;
  final Future<void> Function(String address) close;

  /// Dials the node behind a bridge.
  final Future<BluetoothDialed> Function(int port) dial;

  bool _on = false;
  bool _busy = false;
  bool _again = false;
  int _round = 0;
  Timer? _timer;

  /// The bridges up: address → port, and the computer behind it once known.
  final _ports = <String, int>{};
  final _behind = <String, String>{};

  /// Computers that said they don't know this phone, not asked again until
  /// something is paired.
  final _strangers = <String>{};
  var _missing = <String>{};

  bool get on => _on;

  set on(bool value) {
    if (value == _on) return;
    _on = value;
    if (value) {
      _missing = {};
      look();
      return;
    }
    _timer?.cancel();
    _timer = null;
    for (final address in [..._ports.keys]) {
      _drop(address);
    }
  }

  bool _nearby(DeviceView v) => v.nearby && onNetwork();
  bool _reached(DeviceView v) => v.connected || _nearby(v);

  /// The devices changed: starts trying when a computer went out of reach,
  /// and lets go of Bluetooth for one that is reached another way.
  void look() {
    if (!_on) return;
    final all = computers();
    for (final MapEntry(key: address, value: id) in [..._behind.entries]) {
      final v = all.where((v) => v.device.id == id).firstOrNull;
      final other = v == null || (v.connected ? !v.bluetooth : _nearby(v));
      if (other) _drop(address);
    }
    final missing = {
      for (final v in all)
        if (!_reached(v)) v.device.id,
    };
    final news = missing.difference(_missing).isNotEmpty;
    _missing = missing;
    if (missing.isEmpty) {
      _timer?.cancel();
      _timer = null;
    } else if (news) {
      kick();
    }
  }

  /// Something may have changed (a network went, Bluetooth came on, a
  /// computer came in reach, Linksy was opened): try now.
  void kick() {
    if (!_on || _missing.isEmpty) return;
    _round = 0;
    unawaited(_try());
  }

  /// A device was paired: a computer that didn't know this phone may now.
  void paired() {
    _strangers.clear();
    kick();
  }

  /// The bridge to [address] ended by itself.
  void closed(String address) {
    _ports.remove(address);
    _behind.remove(address);
  }

  void _drop(String address) {
    closed(address);
    unawaited(close(address));
  }

  Future<void> _try() async {
    if (_busy) {
      _again = true;
      return;
    }
    _busy = true;
    _timer?.cancel();
    _timer = null;
    var some = false;
    try {
      do {
        _again = false;
        some = await _askAll();
      } while (_again && _on && _missing.isNotEmpty);
    } finally {
      _busy = false;
    }
    // Without a bonded computer there's nothing to wait for: bonding one
    // kicks. A computer still missing is tried again, less and less often.
    if (!_on || !some || _missing.isEmpty) return;
    final wait = bluetoothWaits[_round.clamp(0, bluetoothWaits.length - 1)];
    _round++;
    _timer = Timer(wait, () => unawaited(_try()));
  }

  /// Asks each bonded computer that may be a missing one; whether there was
  /// any.
  Future<bool> _askAll() async {
    final bonded = await addresses();
    final mine = {for (final v in computers()) v.device.id: v};
    // Where each computer was the last time: those of missing ones first,
    // those of computers reached already not at all.
    final owners = {
      for (final id in mine.keys)
        if (known(id) case final String address) address: id,
    };
    final ask = [
      for (final a in bonded)
        if (_missing.contains(owners[a])) a,
      for (final a in bonded)
        if (owners[a] == null && !_strangers.contains(a)) a,
    ];
    for (final address in ask) {
      if (!_on || _missing.isEmpty) break;
      final id = owners[address];
      if (id != null && !_missing.contains(id)) continue;
      await _reach(address);
    }
    return ask.isNotEmpty;
  }

  Future<void> _reach(String address) async {
    final port = _ports[address] ?? await open(address);
    if (port == null) return;
    if (!_on) return unawaited(close(address));
    _ports[address] = port;
    final got = await dial(port);
    // Ended while it was dialed.
    if (_ports[address] != port) return;
    if (got == BluetoothDialed.stranger) _strangers.add(address);
    if (got != BluetoothDialed.ok) return _drop(address);
    final taken = _behind.values.toSet();
    final v = computers()
        .where(
          (v) =>
              v.connected && v.bluetooth && !taken.contains(v.device.id) ||
              _behind[address] == v.device.id && v.bluetooth,
        )
        .firstOrNull;
    // Reached another way meanwhile.
    if (v == null) return _drop(address);
    _behind[address] = v.device.id;
    learned(v.device.id, address);
    _missing.remove(v.device.id);
  }

  void dispose() {
    on = false;
  }
}
