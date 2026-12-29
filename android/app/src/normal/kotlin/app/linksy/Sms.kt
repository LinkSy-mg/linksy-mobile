package app.linksy

import android.content.Context

/// The normal build has no texting, neither the permissions nor the code: Google Play
/// Protect blocks installing apps that ask for SMS in some countries. The real one is in
/// the "sms" build (src/sms/kotlin); this keeps the same calls, with nothing behind them.
@Suppress("UNUSED_PARAMETER")
object Sms {
    @Volatile var listener: ((String, String) -> Unit)? = null

    const val MOST = 100

    /// Nothing to ask Android for.
    val PERMISSIONS = emptyArray<String>()

    fun declared(ctx: Context) = false
    fun ready(ctx: Context) = false
    fun threads(ctx: Context, limit: Int) = "[]"
    fun messages(ctx: Context, thread: String, beforeMs: Long?, limit: Int): Pair<String, Boolean> = "[]" to false

    fun send(ctx: Context, to: List<String>, text: String, done: (Map<String, Any?>) -> Unit) =
        done(mapOf("ok" to false, "error" to "This version of Linksy can't send texts."))
}
