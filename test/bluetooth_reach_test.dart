import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linksy/app/bluetooth_reach.dart';
import 'package:linksy/core/core_json.dart';
import 'package:linksy/core/models.dart';

/// Computers `a` (at address A) and `b` (at B), and a radio in memory.
class _Radio {
  late final BluetoothReach reach = BluetoothReach(
    computers: () => [
      for (final MapEntry(key: id, value: link) in links.entries)
        DeviceView(
          device: DeviceInfo(
            id: id,
            name: id,
            kind: DeviceKind.desktop,
            os: 'linux',
          ),
          trusted: true,
          connected: link == 'bluetooth' || link == 'lan',
          nearby: link == 'nearby',
          bluetooth: link == 'bluetooth',
        ),
    ],
    onNetwork: () => wifi,
    addresses: () async => bonded,
    known: (id) => known[id],
    learned: (id, address) => known[id] = address,
    open: (address) async {
      opened.add(address);
      return inReach.contains(address) ? 100 + opened.length : null;
    },
    close: (address) async => closed.add(address),
    dial: (port) async {
      dialed.add(port);
      final id = {'A': 'a', 'B': 'b'}[opened.last]!;
      if (answer != BluetoothDialed.ok) return answer;
      links[id] = 'bluetooth';
      reach.look();
      return BluetoothDialed.ok;
    },
  );

  /// How each computer is reached: `lan`, `nearby`, `bluetooth` or not.
  final links = <String, String?>{'a': 'lan'};
  final known = <String, String>{};
  var wifi = true;
  var bonded = ['A'];
  final inReach = {'A', 'B'};
  var answer = BluetoothDialed.ok;
  final opened = <String>[];
  final closed = <String>[];
  final dialed = <int>[];

  void set(String id, String? link) {
    links[id] = link;
    reach.look();
  }
}

void main() {
  void radio(String name, void Function(FakeAsync, _Radio) body) => test(
    name,
    () => fakeAsync((async) {
      final r = _Radio();
      r.reach.on = true;
      async.flushMicrotasks();
      body(async, r);
      r.reach.dispose();
      expect(async.pendingTimers, isEmpty);
    }),
  );

  radio('is left alone while a network reaches the computer', (async, r) {
    async.elapse(const Duration(hours: 1));
    r.set('a', 'nearby');
    async.elapse(const Duration(hours: 1));
    expect(r.opened, isEmpty);
  });

  radio('takes over when the network goes, and lets go when it is back', (
    async,
    r,
  ) {
    r.set('a', null);
    async.flushMicrotasks();
    expect(r.links['a'], 'bluetooth');
    expect(r.known, {'a': 'A'});
    async.elapse(const Duration(hours: 1));
    expect(r.opened, ['A']);
    expect(r.closed, isEmpty);

    r.set('a', 'lan');
    async.flushMicrotasks();
    expect(r.closed, ['A']);
  });

  radio('a computer seen on the network just left counts as gone', (async, r) {
    r.set('a', 'nearby');
    r.wifi = false;
    r.reach.look();
    async.flushMicrotasks();
    expect(r.links['a'], 'bluetooth');
  });

  radio('tries less and less often while nobody is there', (async, r) {
    r.inReach.clear();
    r.set('a', null);
    async.elapse(const Duration(seconds: 29));
    expect(r.opened, hasLength(1));
    async.elapse(const Duration(seconds: 2));
    expect(r.opened, hasLength(2));
    async.elapse(const Duration(hours: 1));
    expect(r.opened.length, inInclusiveRange(12, 16));

    // A computer came in reach: at once.
    r.inReach.add('A');
    r.reach.kick();
    async.flushMicrotasks();
    expect(r.links['a'], 'bluetooth');
  });

  radio('a connection that went quiet is dialed again on its bridge', (
    async,
    r,
  ) {
    r.set('a', null);
    async.flushMicrotasks();
    r.set('a', null);
    async.flushMicrotasks();
    expect(r.links['a'], 'bluetooth');
    expect(r.opened, ['A']);
    expect(r.dialed, [101, 101]);
  });

  radio('a bridge that ended is opened again', (async, r) {
    r.set('a', null);
    async.flushMicrotasks();
    r.reach.closed('A');
    r.set('a', null);
    async.flushMicrotasks();
    expect(r.opened, ['A', 'A']);
    expect(r.links['a'], 'bluetooth');
  });

  radio('a computer reached another way is not asked for the other', (
    async,
    r,
  ) {
    r.bonded = ['A', 'B'];
    r.known['a'] = 'A';
    r.links['b'] = null;
    r.reach.look();
    async.flushMicrotasks();
    expect(r.opened, ['B']);
    expect(r.links, {'a': 'lan', 'b': 'bluetooth'});
  });

  radio('a computer Linksy is not paired with is asked once', (async, r) {
    r.answer = BluetoothDialed.stranger;
    r.set('a', null);
    async.elapse(const Duration(hours: 1));
    expect(r.opened, ['A']);
    expect(r.closed, ['A']);

    r.answer = BluetoothDialed.ok;
    r.reach.paired();
    async.flushMicrotasks();
    expect(r.links['a'], 'bluetooth');
  });

  radio('turned off, it lets go and stays quiet', (async, r) {
    r.set('a', null);
    async.flushMicrotasks();
    r.reach.on = false;
    expect(r.closed, ['A']);
    r.set('a', null);
    async.elapse(const Duration(hours: 1));
    expect(r.opened, ['A']);
  });

  test(
    'without a bonded computer nothing runs',
    () => fakeAsync((async) {
      final r = _Radio()..bonded = [];
      r.reach.on = true;
      r.set('a', null);
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
      r.reach.dispose();
    }),
  );

  test('the core says a device is connected over Bluetooth', () {
    final v = deviceViewFromJson({
      'device': {'id': 'a', 'name': 'PC', 'kind': 'desktop', 'os': 'linux'},
      'connected': true,
      'bluetooth': true,
    });
    expect((v.bluetooth, v.usb, v.away), (true, false, false));
  });
}
