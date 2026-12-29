package app.linksy

import android.content.Context
import android.content.Intent
import android.provider.Settings

/// The normal build has no notification listener: Google Play Protect blocks installing
/// apps that declare one in some countries. The real one is in the "sms" build
/// (src/sms/kotlin); this keeps the same calls, and answers that there is none.
object PhoneNotifications {
    @Volatile var on = false
    @Volatile var posted: ((Map<String, Any?>) -> Unit)? = null
    @Volatile var removed: ((String, Boolean) -> Unit)? = null

    fun allowed(@Suppress("UNUSED_PARAMETER") context: Context) = false

    /// Never asked for here (Dart shows how to get the other build instead).
    fun settingsIntent(@Suppress("UNUSED_PARAMETER") context: Context) = Intent(Settings.ACTION_SETTINGS)

    @Suppress("UNUSED_PARAMETER")
    fun reply(key: String, text: String) = false

    @Suppress("UNUSED_PARAMETER")
    fun act(key: String, action: String) = false

    @Suppress("UNUSED_PARAMETER")
    fun dismiss(key: String) = false
}
