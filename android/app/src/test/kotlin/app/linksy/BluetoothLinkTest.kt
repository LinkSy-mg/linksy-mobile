package app.linksy

import android.bluetooth.BluetoothClass.Device.Major
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class BluetoothLinkTest {
    @Test
    fun `only what can be a computer is dialed`() {
        assertTrue(BluetoothLink.isComputer(Major.COMPUTER, false))
        assertTrue(BluetoothLink.isComputer(Major.UNCATEGORIZED, false))
        assertTrue(BluetoothLink.isComputer(null, false))
        for (other in listOf(Major.AUDIO_VIDEO, Major.PHONE, Major.WEARABLE, Major.PERIPHERAL)) {
            assertFalse(BluetoothLink.isComputer(other, false))
        }
    }

    @Test
    fun `one that offers Linksy is dialed whatever it says it is`() {
        assertTrue(BluetoothLink.isComputer(Major.AUDIO_VIDEO, true))
    }
}
