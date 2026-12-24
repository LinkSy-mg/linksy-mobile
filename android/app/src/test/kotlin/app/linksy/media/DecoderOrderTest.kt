package app.linksy.media

import app.linksy.media.DecoderOrder.Listed
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DecoderOrderTest {
    /// A Qualcomm phone on Android 16, as its list comes (mobile#26).
    private val poco = listOf(
        Listed("c2.qti.avc.decoder", software = false),
        Listed("c2.qti.avc.decoder.low_latency", software = false),
        Listed("c2.qti.avc.decoder.secure", software = false),
        Listed("c2.android.avc.decoder", software = true),
        Listed("OMX.google.h264.decoder", software = true),
    )

    @Test
    fun afterTheHardwareOneItsOthersThenSoftware() = assertEquals(
        listOf("c2.qti.avc.decoder.low_latency", "c2.android.avc.decoder", "OMX.google.h264.decoder"),
        DecoderOrder.after(setOf("c2.qti.avc.decoder"), poco),
    )

    @Test
    fun softwareLastWhateverTheList() = assertEquals(
        listOf("OMX.qcom.video.decoder.avc", "OMX.Exynos.avc.dec", "c2.android.avc.decoder", "OMX.google.h264.decoder"),
        DecoderOrder.after(
            emptySet(),
            listOf(
                Listed("OMX.google.h264.decoder"),
                Listed("OMX.qcom.video.decoder.avc"),
                Listed("c2.android.avc.decoder"),
                Listed("OMX.Exynos.avc.dec"),
            ),
        ),
    )

    @Test
    fun nothingTwiceAndNothingTriedAlready() = assertEquals(
        listOf("c2.qti.avc.decoder.low_latency", "c2.android.avc.decoder"),
        DecoderOrder.after(setOf("c2.qti.avc.decoder", "OMX.google.h264.decoder"), poco + poco),
    )

    @Test
    fun secureDecodersAreLeftOut() =
        assertFalse(DecoderOrder.after(emptySet(), poco).any { it.endsWith(".secure") })

    @Test
    fun onlySoftwareLeft() = assertEquals(
        listOf("c2.android.avc.decoder"),
        DecoderOrder.after(setOf("c2.exynos.h264.decoder"), listOf(Listed("c2.exynos.h264.decoder"), Listed("c2.android.avc.decoder"))),
    )

    @Test
    fun noneLeft() = assertEquals(emptyList<String>(), DecoderOrder.after(setOf("a"), listOf(Listed("a", software = false))))

    @Test
    fun softwareByItsName() {
        for (name in listOf("c2.android.avc.decoder", "OMX.google.h264.decoder", "c2.google.avc.decoder", "AVCDecoder")) {
            assertTrue(name, DecoderOrder.softwareByName(name))
        }
        for (name in listOf("c2.qti.avc.decoder", "OMX.qcom.video.decoder.avc", "c2.exynos.h264.decoder", "OMX.MTK.VIDEO.DECODER.AVC")) {
            assertFalse(name, DecoderOrder.softwareByName(name))
        }
    }
}
