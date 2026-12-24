package app.linksy.files

import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import java.io.File
import java.nio.file.Files

class VolumesTest {
    private lateinit var tmp: File
    private lateinit var phone: File
    private lateinit var card: File

    @Before
    fun folders() {
        tmp = Files.createTempDirectory("volumes").toFile().canonicalFile
        phone = File(tmp, "emulated/0").apply { mkdirs() }
        card = File(tmp, "1234-5678").apply { mkdirs() }
        File(phone, "DCIM").mkdirs()
        File(card, "Music").mkdirs()
        File(card, "Music/song.mp3").writeText("la")
    }

    @After
    fun clean() {
        tmp.deleteRecursively()
    }

    private fun volumes(label: String = "SD card") = Volumes(phone, listOf(label to card))

    @Test
    fun thePhonesStorageIsTheRoot() {
        val v = volumes()
        assertEquals(phone, v.at("/"))
        assertEquals(File(phone, "DCIM"), v.at("/DCIM"))
        assertEquals(File(phone, "New/a.txt"), v.at("New//a.txt"))
    }

    @Test
    fun theCardIsAFolderOfTheRoot() {
        val v = volumes()
        assertEquals(listOf("SD card"), v.cards.keys.toList())
        assertEquals(card, v.at("/SD card"))
        assertEquals(File(card, "Music/song.mp3"), v.at("/SD card/Music/song.mp3"))
        assertEquals("SD card", v.card("/SD card/"))
        assertNull(v.card("/SD card/Music"))
        assertNull(v.card("/DCIM"))
        assertNull(v.card("/"))
    }

    @Test
    fun withNoCardNothingChanges() {
        val v = Volumes(phone)
        assertTrue(v.cards.isEmpty())
        assertEquals(File(phone, "SD card"), v.at("/SD card"))
    }

    @Test
    fun neverOutsideTheStorageItStartsIn() {
        val v = volumes()
        assertNull(v.at("/../1234-5678/Music"))
        assertNull(v.at("/SD card/../../emulated/0/DCIM"))
        Files.createSymbolicLink(File(phone, "out").toPath(), tmp.toPath())
        assertNull(v.at("/out/1234-5678"))
    }

    @Test
    fun aFolderOfThatNameKeepsItsName() {
        File(phone, "SD card").mkdirs()
        val v = volumes()
        assertEquals(listOf("SD card (2)"), v.cards.keys.toList())
        assertEquals(File(phone, "SD card"), v.at("/SD card"))
        assertEquals(card, v.at("/SD card (2)"))
    }

    @Test
    fun twoCardsOfOneNameAndOneWithNone() {
        val drive = File(tmp, "ABCD-EF01").apply { mkdirs() }
        val named = Volumes.named(phone, listOf("SD card" to card, "sd card" to drive, " / " to drive))
        assertEquals(listOf("SD card", "sd card (2)", "-"), named.keys.toList())
        assertEquals(listOf("ABCD-EF01"), Volumes.named(phone, listOf("" to drive)).keys.toList())
    }

    @Test
    fun movingInsideOneStorageIsARename() {
        val v = volumes()
        assertTrue(v.move(File(card, "Music/song.mp3"), File(card, "song.mp3")))
        assertEquals("la", File(card, "song.mp3").readText())
        assertFalse(File(card, "Music/song.mp3").exists())
    }

    @Test
    fun carriedAcrossWithItsDates() {
        val from = File(card, "Music")
        val song = File(from, "song.mp3").apply { setLastModified(1_700_000_000_000) }
        val to = File(phone, "Music")
        assertTrue(Volumes.carry(from, to))
        assertFalse(from.exists())
        assertEquals("la", File(to, "song.mp3").readText())
        assertEquals(1_700_000_000_000, File(to, "song.mp3").lastModified())
        assertFalse(song.exists())
    }

    @Test
    fun nothingIsCarriedOverWhatIsThere() {
        val from = File(card, "Music/song.mp3")
        val to = File(phone, "song.mp3").apply { writeText("mine") }
        assertFalse(Volumes.carry(from, to))
        assertEquals("mine", to.readText())
        assertEquals("la", from.readText())
    }
}
