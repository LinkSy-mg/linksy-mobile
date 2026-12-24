package app.linksy

import android.app.Activity
import android.app.PendingIntent
import android.content.ClipData
import android.content.ClipDescription
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.service.quicksettings.TileService
import android.util.Base64
import android.view.View
import android.widget.Toast
import java.io.ByteArrayOutputStream
import java.io.File
import kotlin.math.max

/// The phone's clipboard: files put on it, what is copied on it for the
/// computers in sync (docs/protocol.md §4.29), and the picture this phone
/// sends of itself (§4.5).
object Clip {
    /// Hands text the tile read to the running app; null while none runs.
    var send: ((String) -> Unit)? = null

    /// Text the tile read, until the app's window takes it: it may be too
    /// long for an intent.
    private var held: String? = null

    fun hold(text: String) {
        held = text
    }

    fun takeHeld(): String? = held.also { held = null }

    private fun clipboard(context: Context) =
        context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager

    /// What is on the clipboard, without reading it (Android shows no toast
    /// for this): when it was copied (0 before Android 8), whether it is
    /// text, and whether the app it came from marked it secret, as password
    /// managers do. Null when nothing is there or Linksy isn't in front.
    fun copied(context: Context): Map<String, Any>? = runCatching {
        val about = clipboard(context).primaryClipDescription ?: return null
        mapOf(
            "at" to if (Build.VERSION.SDK_INT >= 26) about.timestamp else 0L,
            "text" to (about.hasMimeType(ClipDescription.MIMETYPE_TEXT_PLAIN) ||
                about.hasMimeType(ClipDescription.MIMETYPE_TEXT_HTML)),
            // ClipDescription.EXTRA_IS_SENSITIVE since Android 13; apps set
            // this same key on earlier versions.
            "sensitive" to (about.extras?.getBoolean("android.content.extra.IS_SENSITIVE") == true),
        )
    }.getOrNull()

    /// Its text. Android 12 and later tell the user it was read.
    fun text(context: Context): String? = runCatching {
        clipboard(context).primaryClip?.takeIf { it.itemCount > 0 }?.getItemAt(0)?.text?.toString()
    }.getOrNull()

    /// Some computer keeps its Sync Clipboard switch on for this phone (the
    /// app's `clip_sync.<id>`).
    fun synced(context: Context): Boolean =
        context.getSharedPreferences("linksy", Context.MODE_PRIVATE).all
            .any { it.key.startsWith("app.clip_sync.") && it.value == "on" }

    /// Puts [path] on Android's clipboard as a `content://` URI that apps
    /// pasting it may read. Received files outside Received are copied there.
    fun put(context: Context, path: String): Boolean = runCatching {
        val root = File(context.getExternalFilesDir(null), "Received").canonicalFile
        var file = File(path).canonicalFile
        if (!file.path.startsWith(root.path + File.separator)) {
            val dir = File(root, "Clipboard").apply { mkdirs() }
            file = File(dir, file.name).also { file.copyTo(it, overwrite = true) }
        }
        val relative = file.path.removePrefix(root.path + File.separator)
        val uri = Uri.Builder().scheme("content").authority(ReceivedFiles.authority(context))
            .path(relative).build()
        val clipboard = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        clipboard.setPrimaryClip(ClipData.newUri(context.contentResolver, file.name, uri))
        true
    }.getOrDefault(false)

    /// [path] (a saved picture) as a JPEG of at most 128 KiB, base64.
    fun pictureJpeg(path: String): String? = runCatching {
        val source = BitmapFactory.decodeFile(path) ?: return null
        var side = 512
        while (true) {
            val scale = side.toDouble() / max(source.width, source.height)
            val bitmap = if (scale < 1) {
                Bitmap.createScaledBitmap(source, (source.width * scale).toInt(), (source.height * scale).toInt(), true)
            } else {
                source
            }
            for (quality in intArrayOf(85, 70, 55)) {
                val out = ByteArrayOutputStream()
                bitmap.compress(Bitmap.CompressFormat.JPEG, quality, out)
                if (out.size() <= 128 * 1024) return Base64.encodeToString(out.toByteArray(), Base64.NO_WRAP)
            }
            side = side * 3 / 4
            if (side < 96) return null
        }
        @Suppress("UNREACHABLE_CODE")
        null
    }.getOrNull()
}

/// "Send clipboard": Android lets only the app in front read the clipboard,
/// so the tile opens this for a moment, with nothing to see. The text goes to
/// the computers whose Sync Clipboard is on (§4.29) with Linksy staying out
/// of sight; when none has it on or Linksy isn't running, to the app's
/// window, as text copied from a menu does. A clip marked secret stays.
class ClipActivity : Activity() {
    private var done = false
    private val main = Handler(Looper.getMainLooper())

    /// Never left there unseen, over the app the user is in.
    private val giveUp = Runnable { if (!done) finish() }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // A window, for the focus Android wants before a read.
        setContentView(View(this))
        main.postDelayed(giveUp, 3000)
    }

    override fun onDestroy() {
        main.removeCallbacks(giveUp)
        super.onDestroy()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (!hasFocus || done) return
        done = true
        val about = Clip.copied(this)
        val secret = about?.get("sensitive") == true
        val text = if (about?.get("text") == true && !secret) Clip.text(this) else null
        when {
            secret -> say(R.string.clipboard_secret)
            text.isNullOrBlank() -> say(R.string.clipboard_no_text)
            else -> send(text)
        }
        finish()
    }

    private fun send(text: String) {
        val running = Clip.send
        if (running != null && Clip.synced(this)) return running(text)
        Clip.hold(text)
        startActivity(
            Intent(this, MainActivity::class.java).setAction(ShareTarget.ACTION_SHARED)
                .putExtra(ShareTarget.EXTRA_QUICK, true)
                .addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP,
                ),
        )
    }

    private fun say(id: Int) {
        Toast.makeText(applicationContext, Lang.str(this, id), Toast.LENGTH_LONG).show()
    }
}

/// The Quick Settings tile for it.
class ClipTile : TileService() {
    override fun onClick() {
        super.onClick()
        // Behind the lock screen no window has the focus: unlocked first.
        if (isLocked) unlockAndRun(::open) else open()
    }

    private fun open() {
        val read = Intent(this, ClipActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        if (Build.VERSION.SDK_INT >= 34) {
            startActivityAndCollapse(
                PendingIntent.getActivity(this, 0, read, PendingIntent.FLAG_IMMUTABLE),
            )
        } else {
            @Suppress("DEPRECATION", "StartActivityAndCollapseDeprecated")
            startActivityAndCollapse(read)
        }
    }
}
