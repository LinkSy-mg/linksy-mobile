package app.linksy.media

/// The order to try a phone's video decoders in, after the one Android picks by itself
/// gave up (DisplayReceiver): the others as Android ranks them, its own software
/// decoders last, so there is always one that doesn't depend on the phone's chip.
object DecoderOrder {
    /// One decoder from Android's list; [software] as Android says (from Android 10).
    class Listed(val name: String, val software: Boolean = softwareByName(name))

    /// Android's own software decoders by their names, for phones before Android 10.
    fun softwareByName(name: String): Boolean {
        val n = name.lowercase()
        return n.startsWith("c2.android.") || n.startsWith("omx.google.") || n.startsWith("c2.google.") ||
            (!n.startsWith("omx.") && !n.startsWith("c2."))
    }

    /// [listed] without those in [tried], hardware first. Decoders for protected video
    /// are left out: they want a surface this app doesn't have.
    fun after(tried: Set<String>, listed: List<Listed>): List<String> {
        val usable = listed.filter { it.name !in tried && !it.name.endsWith(".secure") }.distinctBy { it.name }
        val (software, hardware) = usable.partition { it.software }
        // Codec 2's software decoder before the older OMX one.
        val (newer, older) = software.partition { it.name.startsWith("c2.") }
        return (hardware + newer + older).map { it.name }
    }
}
