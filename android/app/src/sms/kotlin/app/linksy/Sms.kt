package app.linksy

import android.Manifest
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.ContactsContract
import android.provider.Telephony
import android.telephony.SmsManager
import org.json.JSONArray
import org.json.JSONObject
import java.util.UUID

/// Texting from a computer (docs/protocol.md §4.5), proof of concept: reads the
/// phone's SMS database, sends through SmsManager, and reports new texts.
/// Plain SMS only: MMS and RCS conversations aren't in this provider's `sms` table.
object Sms {
    /// Set by MainActivity: a text arrived (thread id, `SmsMessage` JSON).
    @Volatile var listener: ((String, String) -> Unit)? = null

    private const val SCAN_ROWS = 5000
    private const val SEND_TIMEOUT_MS = 45_000L

    /// What a computer may ask for at once, as the core checks it (desktop 0.19.1).
    const val MOST = 100
    const val MOST_TO = 10
    const val MOST_TEXT = 1600

    /// [to] and [text] as a computer may send them: some recipients, not too many, each a
    /// number Android would text, and a text that isn't empty or too long. Null: fine.
    fun refusal(to: List<String>, text: String): String? = when {
        to.isEmpty() -> "No one to send it to."
        to.size > MOST_TO -> "At most $MOST_TO people at once."
        to.any { !android.telephony.PhoneNumberUtils.isWellFormedSmsAddress(it) } -> "That isn't a phone number."
        text.isBlank() -> "The text is empty."
        text.codePointCount(0, text.length) > MOST_TEXT -> "At most $MOST_TEXT characters."
        else -> null
    }
    private val main = Handler(Looper.getMainLooper())

    /// What Android is asked for: texts, and the names of who wrote them.
    val PERMISSIONS = arrayOf(
        Manifest.permission.READ_SMS, Manifest.permission.SEND_SMS,
        Manifest.permission.RECEIVE_SMS, Manifest.permission.READ_CONTACTS,
    )

    /// Reading and sending are both allowed.
    fun ready(ctx: Context) = allowed(ctx) && canSend(ctx)

    /// Does this build ask for the SMS permissions at all (the "sms" flavor does)?
    @Suppress("DEPRECATION")
    fun declared(ctx: Context): Boolean = try {
        val info = if (Build.VERSION.SDK_INT >= 33)
            ctx.packageManager.getPackageInfo(ctx.packageName, PackageManager.PackageInfoFlags.of(PackageManager.GET_PERMISSIONS.toLong()))
        else ctx.packageManager.getPackageInfo(ctx.packageName, PackageManager.GET_PERMISSIONS)
        info.requestedPermissions?.contains(Manifest.permission.READ_SMS) == true
    } catch (_: Exception) {
        false
    }

    fun allowed(ctx: Context) =
        ctx.checkSelfPermission(Manifest.permission.READ_SMS) == PackageManager.PERMISSION_GRANTED

    private fun canSend(ctx: Context) =
        ctx.checkSelfPermission(Manifest.permission.SEND_SMS) == PackageManager.PERMISSION_GRANTED

    /// What the phone's contacts call [address], or null (also without permission).
    private fun contactName(ctx: Context, address: String): String? {
        if (ctx.checkSelfPermission(Manifest.permission.READ_CONTACTS) != PackageManager.PERMISSION_GRANTED) return null
        if (address.isBlank()) return null
        return try {
            val uri = Uri.withAppendedPath(ContactsContract.PhoneLookup.CONTENT_FILTER_URI, Uri.encode(address))
            ctx.contentResolver.query(uri, arrayOf(ContactsContract.PhoneLookup.DISPLAY_NAME), null, null, null)?.use {
                if (it.moveToFirst()) it.getString(0) else null
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun message(id: Long, type: Int, address: String?, body: String?, date: Long) = JSONObject()
        .put("id", id.toString())
        // Inbox is type 1; sent, outbox, failed and queued are ours.
        .put("from_me", type != Telephony.Sms.MESSAGE_TYPE_INBOX)
        .put("address", address ?: "")
        .put("body", body ?: "")
        .put("date_ms", date)

    /// Conversations, newest first, as a JSON array of `SmsThread`.
    fun threads(ctx: Context, limit: Int): String {
        if (!allowed(ctx)) return "[]"
        val byThread = LinkedHashMap<Long, JSONObject>()
        val names = HashMap<String, String?>()
        try {
            ctx.contentResolver.query(
                Telephony.Sms.CONTENT_URI,
                arrayOf("_id", "thread_id", "address", "body", "date", "read", "type"),
                null, null, "date DESC",
            )?.use { c ->
                var rows = 0
                while (c.moveToNext() && rows++ < SCAN_ROWS) {
                    val type = c.getInt(6)
                    if (type == Telephony.Sms.MESSAGE_TYPE_DRAFT) continue
                    val thread = c.getLong(1)
                    val existing = byThread[thread]
                    if (existing != null) {
                        // Older rows only matter for the unread flag.
                        if (c.getInt(5) == 0 && type == Telephony.Sms.MESSAGE_TYPE_INBOX) existing.put("unread", true)
                        continue
                    }
                    if (byThread.size >= limit) continue
                    val address = c.getString(2) ?: ""
                    val name = names.getOrPut(address) { contactName(ctx, address) }
                    byThread[thread] = JSONObject()
                        .put("id", thread.toString())
                        .put("addresses", JSONArray().put(address))
                        .put("names", JSONArray().apply { if (name != null) put(name) })
                        .put("snippet", c.getString(3) ?: "")
                        .put("date_ms", c.getLong(4))
                        .put("unread", c.getInt(5) == 0 && type == Telephony.Sms.MESSAGE_TYPE_INBOX)
                }
            }
        } catch (_: SecurityException) {
            return "[]"
        }
        return JSONArray(byThread.values.toList()).toString()
    }

    /// One conversation's messages, newest first, older than [beforeMs] if given:
    /// (`SmsMessage` JSON array, whether older ones exist).
    fun messages(ctx: Context, thread: String, beforeMs: Long?, limit: Int): Pair<String, Boolean> {
        if (!allowed(ctx)) return "[]" to false
        val out = JSONArray()
        var more = false
        try {
            val selection = if (beforeMs != null) "thread_id=? AND date<?" else "thread_id=?"
            val args = if (beforeMs != null) arrayOf(thread, beforeMs.toString()) else arrayOf(thread)
            ctx.contentResolver.query(
                Telephony.Sms.CONTENT_URI,
                arrayOf("_id", "address", "body", "date", "type"),
                selection, args, "date DESC",
            )?.use { c ->
                while (c.moveToNext()) {
                    val type = c.getInt(4)
                    if (type == Telephony.Sms.MESSAGE_TYPE_DRAFT) continue
                    if (out.length() >= limit) {
                        more = true
                        break
                    }
                    out.put(message(c.getLong(0), type, c.getString(1), c.getString(2), c.getLong(3)))
                }
            }
        } catch (_: SecurityException) {
            return "[]" to false
        }
        return out.toString() to more
    }

    /// The conversation [address] already has, else one Android makes for it.
    private fun threadFor(ctx: Context, address: String): Long? {
        try {
            ctx.contentResolver.query(
                Telephony.Sms.CONTENT_URI, arrayOf("thread_id"), "address=?", arrayOf(address), "date DESC",
            )?.use { if (it.moveToFirst()) return it.getLong(0) }
        } catch (_: SecurityException) {
        }
        return try {
            Telephony.Threads.getOrCreateThreadId(ctx, address)
        } catch (_: Exception) {
            null
        }
    }

    /// Sends [text] to every number in [to]. [done] (on the main thread) gets
    /// `ok`, `error`, and for the first recipient the `thread` and sent `message`.
    fun send(ctx: Context, to: List<String>, text: String, done: (Map<String, Any?>) -> Unit) {
        val app = ctx.applicationContext
        refusal(to, text)?.let { return done(mapOf("ok" to false, "error" to it)) }
        if (!canSend(app)) return done(mapOf("ok" to false, "error" to "This phone hasn't allowed sending texts."))
        val manager = if (Build.VERSION.SDK_INT >= 31) app.getSystemService(SmsManager::class.java)
        else @Suppress("DEPRECATION") SmsManager.getDefault()
        if (manager == null) return done(mapOf("ok" to false, "error" to "This phone can't send texts."))

        val parts = manager.divideMessage(text)
        val action = "app.linksy.SMS_SENT." + UUID.randomUUID()
        var pending = to.size * parts.size
        var failure: String? = null
        var finished = false
        lateinit var receiver: BroadcastReceiver

        fun finish() {
            if (finished) return
            finished = true
            try { app.unregisterReceiver(receiver) } catch (_: Exception) {}
            val now = System.currentTimeMillis()
            val first = to.first()
            val thread = if (failure == null) threadFor(app, first) else null
            done(
                buildMap {
                    put("ok", failure == null)
                    put("error", failure)
                    if (thread != null) {
                        put("thread", thread.toString())
                        put("message", JSONObject().put("id", "sent-$now").put("from_me", true)
                            .put("address", first).put("body", text).put("date_ms", now).toString())
                    }
                },
            )
        }

        receiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                if (resultCode != android.app.Activity.RESULT_OK && failure == null) {
                    failure = "The network refused the text (code $resultCode)."
                }
                if (--pending <= 0) finish()
            }
        }
        val filter = IntentFilter(action)
        if (Build.VERSION.SDK_INT >= 33) app.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
        else app.registerReceiver(receiver, filter)
        main.postDelayed({
            if (!finished) {
                failure = failure ?: "Timed out waiting for the network."
                finish()
            }
        }, SEND_TIMEOUT_MS)

        try {
            var code = 0
            for (number in to) {
                val sent = ArrayList<PendingIntent>()
                for (i in parts.indices) {
                    sent.add(
                        PendingIntent.getBroadcast(
                            app, code++, Intent(action).setPackage(app.packageName),
                            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
                        ),
                    )
                }
                manager.sendMultipartTextMessage(number, null, parts, sent, null)
            }
        } catch (e: Exception) {
            failure = e.message ?: "Sending failed."
            finish()
        }
    }

    /// A text that just arrived from [address]: finds its row (for the thread
    /// and id Android gave it) shortly after, since the default SMS app writes
    /// it after this broadcast.
    fun received(ctx: Context, address: String, body: String, whenMs: Long, done: () -> Unit) {
        val app = ctx.applicationContext
        main.postDelayed({
            Thread {
                var thread: String? = null
                var message: JSONObject? = null
                try {
                    if (allowed(app)) {
                        app.contentResolver.query(
                            Telephony.Sms.Inbox.CONTENT_URI,
                            arrayOf("_id", "thread_id", "address", "body", "date"),
                            "address=? AND date>=?", arrayOf(address, (whenMs - 120_000).toString()), "date DESC",
                        )?.use {
                            if (it.moveToFirst()) {
                                thread = it.getLong(1).toString()
                                message = message(it.getLong(0), Telephony.Sms.MESSAGE_TYPE_INBOX, it.getString(2), it.getString(3), it.getLong(4))
                            }
                        }
                    }
                } catch (_: Exception) {
                }
                if (thread == null) {
                    // Not written yet: still worth showing, under the thread Android knows.
                    thread = threadFor(app, address)?.toString()
                    message = message(0, Telephony.Sms.MESSAGE_TYPE_INBOX, address, body, whenMs)
                        .put("id", "rx-$whenMs")
                }
                val t = thread
                val m = message
                if (t != null && m != null) listener?.invoke(t, m.toString())
                done()
            }.start()
        }, 1500)
    }
}
