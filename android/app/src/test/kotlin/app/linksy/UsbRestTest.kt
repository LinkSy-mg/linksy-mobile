package app.linksy

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

/// How long a computer that said nothing on the cable rests (mobile#42).
class UsbRestTest {
    @Test
    fun theRestGrowsThenStays() {
        assertEquals(10_000L, UsbBridge.restFor(1))
        assertEquals(30_000L, UsbBridge.restFor(2))
        assertEquals(60_000L, UsbBridge.restFor(3))
        assertEquals(60_000L, UsbBridge.restFor(50))
    }

    /// The bridge gives up after 5 s of nothing: every rest is longer, so it
    /// is never opened back to back again.
    @Test
    fun everyRestOutlastsTheBridge() {
        for (tries in 0..10) assertTrue(UsbBridge.restFor(tries) > 5_000L)
    }
}
