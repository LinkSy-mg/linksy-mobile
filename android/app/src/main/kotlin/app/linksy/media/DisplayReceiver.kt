package app.linksy.media

import android.media.MediaCodec
import android.media.MediaCodecList
import android.media.MediaFormat
import android.os.Build
import android.util.Log
import android.view.Surface
import app.linksy.Logs
import io.flutter.view.TextureRegistry
import java.util.concurrent.atomic.AtomicBoolean

/// This phone as a computer's second display (docs/protocol.md §4.8, kind
/// `display`): decodes the computer's H.264 (Annex-B, no framing) into a
/// Flutter texture. Input goes back separately, from Dart.
class DisplayReceiver(
    private val session: String,
    private val producer: TextureRegistry.SurfaceProducer,
    private val onSize: (Int, Int) -> Unit,
    private val onEnded: () -> Unit,
) {
    private val format = MediaFormat.createVideoFormat(MIME, 1920, 1080).apply {
        // A keyframe of a busy desktop is big; make sure one always fits.
        setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, 2 * 1024 * 1024)
        // Out as soon as decoded, not held for the next frame (where the decoder can)
        if (Build.VERSION.SDK_INT >= 30) setInteger(MediaFormat.KEY_LOW_LATENCY, 1)
        setInteger(MediaFormat.KEY_PRIORITY, 0)
    }

    /// The decoder in use, and its name for the log. One that gives up before its first
    /// picture is replaced by the phone's next ([replace], mobile#26); [swap] guards
    /// that change and the release, so nothing opens a decoder after [stop].
    @Volatile private var decoder: MediaCodec
    private var name = "?"
    private val swap = Any()

    /// Where the pictures go, asked for on the main thread only.
    private var surface: Surface

    /// Decoders still to try: Android's own pick (null) first, the others once it failed.
    private val candidates = ArrayDeque<String?>(listOf(null))
    private val tried = mutableSetOf<String>()
    private var listed = false

    /// A picture came out: this decoder stays, and its failing ends the session.
    @Volatile private var settled = false
    private val running = AtomicBoolean(true)
    private val input: Thread
    private val output: Thread
    private val idle: Thread

    /// The stream, cut into pictures; [lock] guards both, read from two threads.
    private val lock = Any()
    private val nals = AnnexB()
    private val units = AccessUnits(::queue)

    /// What the decoder got before its first picture, for one that takes over, and the
    /// decoder that has all of it; under [lock].
    private val given = ArrayList<Pair<ByteArray, Boolean>>()
    private var givenBytes = 0
    private var fed: MediaCodec

    /// When bytes last came, in nanoseconds; 0 once what they held is queued.
    @Volatile private var lastData = 0L

    init {
        // The desktop sends 1920×1080 today; the decoder adapts to the stream.
        producer.setSize(1920, 1080)
        surface = producer.surface
        decoder = open() ?: throw IllegalStateException("no H.264 decoder on this phone takes the stream")
        fed = decoder
        producer.setCallback(object : TextureRegistry.SurfaceProducer.Callback {
            // The texture gets a new surface when the app comes back.
            override fun onSurfaceAvailable() {
                synchronized(swap) {
                    surface = producer.surface
                    runCatching { decoder.setOutputSurface(surface) }
                }
            }
        })
        input = Thread(::readLoop, "linksy-display-in").apply { start() }
        output = Thread(::renderLoop, "linksy-display-out").apply { start() }
        idle = Thread(::idleLoop, "linksy-display-idle").apply { start() }
    }

    /// The next decoder that takes the stream and starts: the one Android picks, then
    /// the phone's others, Android's software ones last (DecoderOrder). Null when none
    /// is left. Under [swap] once the threads run.
    private fun open(): MediaCodec? {
        while (running.get()) {
            if (candidates.isEmpty()) {
                if (listed) return null
                listed = true
                candidates += DecoderOrder.after(tried, decoders())
                continue
            }
            val wanted = candidates.removeFirst()
            val codec = runCatching {
                if (wanted == null) MediaCodec.createDecoderByType(MIME) else MediaCodec.createByCodecName(wanted)
            }.getOrNull() ?: continue
            val known = describe(codec)
            tried += codec.name
            if (Build.VERSION.SDK_INT >= 29) tried += codec.canonicalName
            try {
                codec.configure(format, surface, null, 0)
                codec.start()
                name = known
                Logs.add("Display decoder: $known")
                return codec
            } catch (e: Exception) {
                Logs.add("Display decoder: $known refused the stream ($e)")
                runCatching { codec.release() }
            }
        }
        return null
    }

    /// The phone's H.264 decoders, as Android ranks them.
    private fun decoders(): List<DecoderOrder.Listed> = runCatching {
        MediaCodecList(MediaCodecList.REGULAR_CODECS).codecInfos
            .filter { !it.isEncoder && it.supportedTypes.any { type -> type.equals(MIME, ignoreCase = true) } }
            .filter { Build.VERSION.SDK_INT < 29 || !it.isAlias }
            .map {
                if (Build.VERSION.SDK_INT >= 29) DecoderOrder.Listed(it.name, it.isSoftwareOnly) else DecoderOrder.Listed(it.name)
            }
    }.getOrDefault(emptyList())

    /// The codec's name, and whether it's the phone's hardware.
    private fun describe(codec: MediaCodec): String {
        val id = runCatching { codec.name }.getOrDefault("?")
        if (Build.VERSION.SDK_INT < 29) return id
        return id + if (runCatching { codec.codecInfo.isHardwareAccelerated }.getOrDefault(false)) " (hardware)" else " (software)"
    }

    /// [failed] gave up before its first picture: the next decoder takes its place, and
    /// [queue] gives it what [failed] got. False when the session is over, a picture
    /// had come out, or no decoder is left.
    private fun replace(failed: MediaCodec, cause: Exception): Boolean {
        synchronized(swap) {
            if (!running.get()) return false
            if (decoder !== failed) return true
            if (settled) return false
            Logs.add("Display decoder: $name stopped before its first picture ($cause)")
            runCatching { failed.release() }
            decoder = open() ?: return false
            return true
        }
    }

    private fun readLoop() {
        try {
            while (running.get()) {
                val chunk = NativeSession.read(session) ?: break
                synchronized(lock) {
                    nals.push(chunk, units::push)
                    lastData = System.nanoTime()
                }
            }
        } catch (e: Exception) {
            end("display stream stopped", e)
            return
        }
        end()
    }

    /// A picture only ends where the next one starts (its delimiter), so the last
    /// one would wait for the next: fine while things move, but after a tap the
    /// computer may send one frame and nothing more. Once the stream has been quiet
    /// for [QUIET_NS], what's buffered goes to the decoder as it is. The desktop
    /// writes whole frames, so by then it's a whole one.
    private fun idleLoop() {
        try {
            while (running.get()) {
                Thread.sleep(4)
                val last = lastData
                if (last == 0L || System.nanoTime() - last < QUIET_NS) continue
                synchronized(lock) {
                    if (!running.get() || lastData != last) return@synchronized
                    nals.end(units::push)
                    units.end()
                    lastData = 0L
                }
            }
        } catch (_: InterruptedException) {
            return
        } catch (e: IllegalStateException) {
            // A codec call can outlive stop's bounded joins, or fail during playback.
            end("display decoder stopped during idle flush", e)
        }
    }

    /// One whole picture (or SPS+PPS, as codec config) per input buffer, with
    /// one timestamp: a decoder fed slice by slice never sees a full frame.
    /// Always under [lock].
    private fun queue(unit: ByteArray, config: Boolean) {
        if (!settled) {
            given += unit to config
            givenBytes += unit.size
        }
        while (running.get()) {
            val codec = decoder
            try {
                if (fed === codec) {
                    feed(codec, unit, config)
                } else {
                    // It took over: it starts from what the first one got, this unit included.
                    for ((bytes, isConfig) in given) feed(codec, bytes, isConfig)
                    fed = codec
                }
                break
            } catch (e: IllegalStateException) {
                if (!replace(codec, e)) throw e
            }
        }
        // Too much to give again: whatever decodes this stays.
        if (!settled && givenBytes > GIVEN_MAX) synchronized(swap) { if (decoder === fed) settled = true }
        if (settled && given.isNotEmpty()) {
            given.clear()
            givenBytes = 0
        }
    }

    /// Puts [unit] in [codec]'s input, waiting for room there.
    private fun feed(codec: MediaCodec, unit: ByteArray, config: Boolean) {
        val flags = if (config) MediaCodec.BUFFER_FLAG_CODEC_CONFIG else 0
        while (running.get()) {
            val index = codec.dequeueInputBuffer(10_000)
            if (index < 0) continue
            val buffer = codec.getInputBuffer(index) ?: return
            if (unit.size > buffer.capacity()) {
                Log.w("linksy", "display frame of ${unit.size} bytes doesn't fit, skipped")
                codec.queueInputBuffer(index, 0, 0, System.nanoTime() / 1000, 0)
                return
            }
            buffer.clear()
            buffer.put(unit)
            codec.queueInputBuffer(index, 0, unit.size, System.nanoTime() / 1000, flags)
            return
        }
    }

    private fun renderLoop() {
        val info = MediaCodec.BufferInfo()
        while (running.get()) {
            val codec = decoder
            try {
                when (val index = codec.dequeueOutputBuffer(info, 10_000)) {
                    MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                        val f = codec.outputFormat
                        val w = if (f.containsKey("crop-right")) f.getInteger("crop-right") - f.getInteger("crop-left") + 1
                        else f.getInteger(MediaFormat.KEY_WIDTH)
                        val h = if (f.containsKey("crop-bottom")) f.getInteger("crop-bottom") - f.getInteger("crop-top") + 1
                        else f.getInteger(MediaFormat.KEY_HEIGHT)
                        producer.setSize(w, h)
                        onSize(w, h)
                    }
                    in 0..Int.MAX_VALUE -> {
                        codec.releaseOutputBuffer(index, true)
                        if (!settled) synchronized(swap) { if (decoder === codec) settled = true }
                    }
                }
            } catch (e: Exception) {
                if (!running.get()) return
                if (!replace(codec, e)) return end("display decoder stopped", e)
            }
        }
    }

    private fun end(message: String = "", cause: Exception? = null) {
        if (!running.compareAndSet(true, false)) return
        if (cause != null) Log.w("linksy", message, cause)
        onEnded()
    }

    fun stop() {
        running.set(false)
        NativeSession.finish(session)
        idle.interrupt()
        input.join(300)
        output.join(300)
        idle.join(300)
        synchronized(swap) {
            runCatching { decoder.stop() }
            runCatching { decoder.release() }
        }
        producer.release()
    }

    private companion object {
        const val MIME = MediaFormat.MIMETYPE_VIDEO_AVC

        /// How much is kept to give a decoder that takes over: several seconds of a
        /// busy screen. A decoder that took more without a picture isn't replaced.
        const val GIVEN_MAX = 16 * 1024 * 1024

        /// Quiet this long, the frame so far is whole: about a frame at 50 fps,
        /// and longer than the gaps inside one frame on Wi-Fi.
        const val QUIET_NS = 20_000_000L
    }

    /// Groups NAL units into access units (docs/protocol.md §7): a new picture starts
    /// at an access unit delimiter (type 9, which the desktop sends before each
    /// frame), at SEI/SPS/PPS after a slice, or at a slice whose
    /// first_mb_in_slice is 0. SPS and PPS go out together as codec config,
    /// again only when they change.
    private class AccessUnits(private val emit: (ByteArray, Boolean) -> Unit) {
        private val unit = java.io.ByteArrayOutputStream()
        private var hasPicture = false
        private val config = java.io.ByteArrayOutputStream()
        private var sentConfig = ByteArray(0)

        fun push(nal: ByteArray) {
            val header = if (nal.size > 3 && nal[2].toInt() == 1) 3 else 4
            if (nal.size <= header) return
            when (val type = nal[header].toInt() and 0x1f) {
                7, 8 -> {
                    flush()
                    if (type == 7) config.reset()
                    config.write(nal)
                }
                1, 5 -> {
                    val firstSlice = nal.size > header + 1 && (nal[header + 1].toInt() and 0x80) != 0
                    if (hasPicture && firstSlice) flush()
                    sendConfig()
                    unit.write(nal)
                    hasPicture = true
                }
                6, 9, in 14..18 -> {
                    if (hasPicture) flush()
                    unit.write(nal)
                }
                else -> unit.write(nal)
            }
        }

        private fun sendConfig() {
            if (config.size() == 0) return
            val bytes = config.toByteArray()
            config.reset()
            if (!bytes.contentEquals(sentConfig)) {
                sentConfig = bytes
                emit(bytes, true)
            }
        }

        /// The stream paused: the picture so far is whole.
        fun end() = flush()

        private fun flush() {
            // Before the first slice, keep what leads the picture (AUD, SEI).
            if (!hasPicture) return
            emit(unit.toByteArray(), false)
            unit.reset()
            hasPicture = false
        }
    }

    /// Splits an Annex-B byte stream into NAL units (each with its start
    /// code), across chunk boundaries.
    private class AnnexB {
        private var buf = ByteArray(0)

        fun push(chunk: ByteArray, emit: (ByteArray) -> Unit) {
            buf += chunk
            var start = next(0) ?: run { return }
            while (true) {
                val end = next(start + 3) ?: break
                emit(buf.copyOfRange(start, end))
                start = end
            }
            buf = buf.copyOfRange(start, buf.size)
        }

        /// The stream paused: what's left is a whole NAL unit.
        fun end(emit: (ByteArray) -> Unit) {
            if (next(0) == 0 && buf.size > 4) emit(buf)
            buf = ByteArray(0)
        }

        /// Index of the next start code (00 00 01, or 00 00 00 01) from [from].
        private fun next(from: Int): Int? {
            var i = from
            while (i + 3 <= buf.size) {
                if (buf[i].toInt() == 0 && buf[i + 1].toInt() == 0) {
                    if (buf[i + 2].toInt() == 1) return if (i > 0 && buf[i - 1].toInt() == 0 && i - 1 >= from) i - 1 else i
                    if (i + 4 <= buf.size && buf[i + 2].toInt() == 0 && buf[i + 3].toInt() == 1) return i
                }
                i++
            }
            return null
        }
    }
}
