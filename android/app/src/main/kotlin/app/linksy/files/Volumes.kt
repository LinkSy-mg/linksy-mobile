package app.linksy.files

import java.io.File

/// All files (FileServer): where a computer's path is on the phone. `/` is the phone's
/// own storage, and a memory card or USB drive that is in shows there as one more
/// folder, under the name Android gives it (desktop#93).
class Volumes(main: File, cards: List<Pair<String, File>> = emptyList()) {
    val main: File = main.canonicalFile

    /// Each card's folder in `/`, by its name there.
    val cards: Map<String, File> = named(this.main, cards)

    private fun parts(path: String) = path.split('/').filter { it.isNotEmpty() }

    /// The card whose folder in `/` [path] is; null for anything else, its files too.
    fun card(path: String): String? = parts(path).singleOrNull()?.takeIf { it in cards }

    /// The file at [path]; null when that would be outside the storage it starts in.
    fun at(path: String): File? {
        val parts = parts(path)
        val card = parts.firstOrNull()?.let(cards::get)
        val root = card ?: main
        val rest = if (card != null) parts.drop(1) else parts
        return File(root, rest.joinToString("/")).canonicalFile.takeIf { inside(it, root) }
    }

    private fun inside(file: File, root: File) = file == root || file.path.startsWith(root.path + "/")

    private fun rootOf(file: File) = (cards.values + main).firstOrNull { inside(file, it) }

    /// Moves [from] to [to]. Between the phone's storage and a card nothing can be
    /// renamed across, so it's copied there first and deleted here after.
    fun move(from: File, to: File): Boolean {
        if (from.renameTo(to)) return true
        if (rootOf(from) == rootOf(to)) return false
        return carry(from, to)
    }

    companion object {
        /// [cards] by a name each can have as a folder of [main]: Android's label, with
        /// a number when the phone's storage or another card has that name already.
        fun named(main: File, cards: List<Pair<String, File>>): Map<String, File> {
            val names = linkedMapOf<String, File>()
            for ((label, dir) in cards) {
                val base = label.replace('/', '-').trim().trim('.').ifEmpty { dir.name }
                var name = base
                var n = 2
                while (names.keys.any { it.equals(name, ignoreCase = true) } || File(main, name).exists()) {
                    name = "$base ($n)"
                    n++
                }
                names[name] = dir.canonicalFile
            }
            return names
        }

        /// Copies [from] to [to], which isn't there yet, with its dates, then deletes
        /// [from]. A copy that fails leaves [from] as it was and nothing at [to].
        fun carry(from: File, to: File): Boolean {
            if (to.exists()) return false
            if (!runCatching { from.copyRecursively(to) }.getOrDefault(false)) {
                to.deleteRecursively()
                return false
            }
            from.walkTopDown().forEach { File(to, it.relativeTo(from).path).setLastModified(it.lastModified()) }
            return from.deleteRecursively()
        }
    }
}
