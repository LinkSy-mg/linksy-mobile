package app.linksy

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothClass
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.os.Build
import android.os.ParcelFileDescriptor
import android.os.SystemClock
import android.system.Os
import android.system.OsConstants
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.IOException
import java.util.UUID
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors

/// Linksy over Bluetooth (docs/protocol.md §4.30), for when the phone and a
/// computer share no network. The computer offers a serial service that only
/// devices bonded with it in the system's Bluetooth settings reach. This
/// connects to it and copies bytes between its socket and linksy-core's
/// bridge ([NativeCable.bluetooth]), which speaks the cable's framing; the
/// node dials the bridge's port on 127.0.0.3.
///
/// Which computer to try, and when, is the app's (lib/app/bluetooth_reach.dart).
@SuppressLint("MissingPermission") // [allowed] is checked first.
object BluetoothLink {
    /// Linksy's service on a computer.
    private val SERVICE: UUID = UUID.fromString("6c696e6b-7379-4d47-9a10-426c75650001")

    /// Little waits between the radio and QUIC, which would else see seconds of delay.
    private const val ROOM = 64 * 1024

    /// A computer that comes in reach by our own dialing isn't news for this long.
    private const val OWN_MS = 20_000L

    /// The bridge of the computer at an address ended.
    @Volatile var closed: ((String) -> Unit)? = null

    /// Bluetooth came on, or a computer came in reach or was bonded: worth a try.
    @Volatile var changed: (() -> Unit)? = null

    private val links = ConcurrentHashMap<String, Link>()
    private val dialed = ConcurrentHashMap<String, Long>()

    /// One dial at a time: that's all a radio does well.
    private val dialer = Executors.newSingleThreadExecutor { Thread(it, "linksy-bluetooth").apply { isDaemon = true } }

    fun allowed(context: Context) = Build.VERSION.SDK_INT < 31 ||
        context.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) == PackageManager.PERMISSION_GRANTED

    private fun adapter(context: Context): BluetoothAdapter? =
        context.getSystemService(BluetoothManager::class.java)?.adapter

    /// `none` (no Bluetooth here), `denied`, `off`, `unpaired` (no computer
    /// bonded) or `ready`.
    fun state(context: Context): String = runCatching {
        val adapter = adapter(context)
        when {
            adapter == null -> "none"
            !allowed(context) -> "denied"
            !adapter.isEnabled -> "off"
            computers(context).isEmpty() -> "unpaired"
            else -> "ready"
        }
    }.getOrDefault("none")

    /// The addresses of the bonded devices that can be a computer.
    fun computers(context: Context): List<String> = runCatching {
        val adapter = adapter(context)
        if (adapter == null || !allowed(context) || !adapter.isEnabled) return emptyList()
        adapter.bondedDevices.orEmpty()
            .filter { isComputer(it.bluetoothClass?.majorDeviceClass, it.uuids?.any { u -> u.uuid == SERVICE } == true) }
            .map { it.address }
    }.getOrDefault(emptyList())

    /// Headphones, watches and phones are never dialed. A computer may not
    /// say what it is, or not say yet that it offers Linksy.
    fun isComputer(major: Int?, offersLinksy: Boolean) = offersLinksy || when (major) {
        null, BluetoothClass.Device.Major.COMPUTER, BluetoothClass.Device.Major.MISC,
        BluetoothClass.Device.Major.UNCATEGORIZED -> true
        else -> false
    }

    /// Connects to Linksy on the computer at [address]: [answer] gets the
    /// bridge's port, or null. Takes up to some 12 s when it isn't there.
    fun open(context: Context, address: String, answer: (Int?) -> Unit) {
        links[address]?.let { return answer(it.port) }
        dialer.execute { answer(runCatching { dial(context, address) }.getOrNull()) }
    }

    private fun dial(context: Context, address: String): Int? {
        val adapter = adapter(context) ?: return null
        if (!allowed(context) || !adapter.isEnabled) return null
        dialed[address] = SystemClock.elapsedRealtime()
        val socket = try {
            adapter.getRemoteDevice(address).createRfcommSocketToServiceRecord(SERVICE)
        } catch (e: IOException) {
            Logs.add("Bluetooth: no socket ($e)")
            return null
        }
        try {
            socket.connect()
        } catch (e: IOException) {
            // Out of reach, or no Linksy there that does Bluetooth
            Logs.add("Bluetooth: a computer didn't answer (${e.message})")
            runCatching { socket.close() }
            return null
        } finally {
            dialed[address] = SystemClock.elapsedRealtime()
        }
        val link = try {
            Link(address, socket)
        } catch (e: IOException) {
            Logs.add("Bluetooth: no bridge ($e)")
            runCatching { socket.close() }
            return null
        }
        links[address] = link
        link.start()
        Logs.add("Bluetooth: connected, bridge on 127.0.0.3:${link.port}")
        return link.port
    }

    fun close(address: String) {
        links[address]?.close("let go")
    }

    fun closeAll() {
        for (link in links.values) link.close("turned off")
    }

    private var receiver: BroadcastReceiver? = null

    fun watch(context: Context) {
        if (receiver != null) return
        val heard = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                val news = when (intent.action) {
                    BluetoothAdapter.ACTION_STATE_CHANGED ->
                        intent.getIntExtra(BluetoothAdapter.EXTRA_STATE, -1) == BluetoothAdapter.STATE_ON
                    BluetoothDevice.ACTION_BOND_STATE_CHANGED ->
                        intent.getIntExtra(BluetoothDevice.EXTRA_BOND_STATE, -1) == BluetoothDevice.BOND_BONDED
                    BluetoothDevice.ACTION_ACL_CONNECTED -> {
                        @Suppress("DEPRECATION")
                        val address = intent.getParcelableExtra<BluetoothDevice>(BluetoothDevice.EXTRA_DEVICE)?.address
                        address in computers(context) && !ours(address)
                    }
                    else -> false
                }
                if (news) changed?.invoke()
            }
        }
        receiver = heard
        // System broadcasts: no export flag needed.
        context.applicationContext.registerReceiver(
            heard,
            IntentFilter(BluetoothAdapter.ACTION_STATE_CHANGED).apply {
                addAction(BluetoothDevice.ACTION_BOND_STATE_CHANGED)
                addAction(BluetoothDevice.ACTION_ACL_CONNECTED)
            },
        )
    }

    private fun ours(address: String?): Boolean {
        val at = dialed[address ?: return false] ?: return false
        return SystemClock.elapsedRealtime() - at < OWN_MS
    }

    /// One computer's socket, and the bridge's end of the socket pair.
    private class Link(val address: String, private val socket: BluetoothSocket) {
        private val mine: ParcelFileDescriptor
        val port: Int
        private val since = SystemClock.elapsedRealtime()
        @Volatile private var done = false
        @Volatile private var bytesIn = 0L
        @Volatile private var bytesOut = 0L

        init {
            val (mine, theirs) = ParcelFileDescriptor.createSocketPair()
            for (end in listOf(mine, theirs)) runCatching {
                if (Build.VERSION.SDK_INT >= 26) {
                    Os.setsockoptInt(end.fileDescriptor, OsConstants.SOL_SOCKET, OsConstants.SO_SNDBUF, ROOM)
                }
            }
            this.mine = mine
            port = NativeCable.bluetooth(theirs.detachFd())
            if (port <= 0) {
                mine.close()
                throw IOException("the core gave none")
            }
        }

        fun start() {
            Thread({
                pump(socket.inputStream::read, FileOutputStream(mine.fileDescriptor)::write) { bytesIn += it }
            }, "linksy-bt-in").start()
            Thread({
                pump(FileInputStream(mine.fileDescriptor)::read, socket.outputStream::write) { bytesOut += it }
            }, "linksy-bt-out").start()
        }

        private fun pump(read: (ByteArray) -> Int, write: (ByteArray, Int, Int) -> Unit, count: (Int) -> Unit) {
            val buf = ByteArray(16_384)
            val why = try {
                while (true) {
                    val n = read(buf)
                    if (n < 0) break
                    write(buf, 0, n)
                    count(n)
                }
                "ended"
            } catch (e: IOException) {
                "stopped (${e.message})"
            }
            close(why)
        }

        fun close(why: String) {
            synchronized(this) {
                if (done) return
                done = true
            }
            links.remove(address, this)
            // Shutting it down also wakes a read still waiting, here and in the core.
            runCatching { Os.shutdown(mine.fileDescriptor, OsConstants.SHUT_RDWR) }
            runCatching { socket.close() }
            runCatching { mine.close() }
            val seconds = (SystemClock.elapsedRealtime() - since) / 1000
            Logs.add("Bluetooth: $why after $seconds s ($bytesIn bytes in, $bytesOut out)")
            closed?.invoke(address)
        }
    }
}
