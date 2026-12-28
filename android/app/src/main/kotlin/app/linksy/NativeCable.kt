package app.linksy

/// The Rust side of the USB cable and Bluetooth (rust/src/cable.rs,
/// linksy-core's `cable`).
object NativeCable {
    init {
        System.loadLibrary("linksy_bridge")
    }

    /// Hands [fd] (detached, now Rust's) to the bridge; its port, or -1.
    /// [version] is the accessory's version string: "2" and up turns on the
    /// framing's hello and keepalives.
    external fun bridge(fd: Int, version: String?): Int

    /// The same for Bluetooth (`cable::phone_bridge_bluetooth`): [fd] is one
    /// end of a socket pair, the port is on 127.0.0.3.
    external fun bluetooth(fd: Int): Int
}
