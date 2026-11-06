// Localization singleton. Every player-facing string goes through Loc.tr("key", { args }).
// Tables: app/i18n/<lang>.js (plain objects, no sentence concatenation - full sentences per key).
// Which language is used (first match wins), the same order as Scrapfall:
//   1. the player's choice in Settings, when it is not Auto (settings.language == "")
//   2. the QtMesh Games launcher: QTMESH_LANG. Web builds receive it as the qtmesh_lang
//      query parameter, which the page shell copies into that variable. --lang= is accepted too.
//   3. the device / OS language
//   4. English
// Bindings that call tr() re-evaluate when `language` changes because tr() reads it.
// scripts/check-i18n.py (run by ctest) verifies that every key used in QML/JS exists in every
// language table and that the tables have identical key sets.
pragma Singleton
import QtQuick
import "i18n/en.js" as En
import "i18n/pt_BR.js" as PtBR
import "i18n/de.js" as De
import "i18n/ru.js" as Ru
import "i18n/fr.js" as Fr
import "i18n/pl.js" as Pl
import "i18n/tr.js" as Tr
import "i18n/es.js" as Es
import "i18n/it.js" as It

QtObject {
    id: loc
    property string language: "en"
    // Release priority, and the order of the settings buttons.
    // Each name is that language's own name and is never translated.
    readonly property var languages: [
        { code: "en", name: "English" },
        { code: "pt_BR", name: "Português (Brasil)" },
        { code: "de", name: "Deutsch" },
        { code: "ru", name: "Русский" },
        { code: "fr", name: "Français" },
        { code: "pl", name: "Polski" },
        { code: "tr", name: "Türkçe" },
        { code: "es", name: "Español" },
        { code: "it", name: "Italiano" }
    ]
    readonly property var tables: ({
        en: En.strings, pt_BR: PtBR.strings, de: De.strings, ru: Ru.strings,
        fr: Fr.strings, pl: Pl.strings, tr: Tr.strings, es: Es.strings, it: It.strings
    })

    // "pt-br", "PT_br", "pt" -> "pt_BR" (a bare language matches the first supported variant).
    function matchCode(raw) {
        if (raw === undefined || raw === null) return ""
        const r = String(raw).trim().replace(/-/g, "_").split(".")[0].split("@")[0]
        if (!r) return ""
        const low = r.toLowerCase()
        for (let i = 0; i < languages.length; ++i)
            if (languages[i].code.toLowerCase() === low) return languages[i].code
        const lang = low.split("_")[0]
        for (let i = 0; i < languages.length; ++i)
            if (languages[i].code.toLowerCase().split("_")[0] === lang) return languages[i].code
        return ""
    }

    function argLang() {
        const a = Qt.application.arguments
        for (let i = 0; i < a.length; ++i) {
            const s = String(a[i])
            if (s.indexOf("--lang=") === 0) return s.substring("--lang=".length)
        }
        return ""
    }

    function launcherRaw() {
        let env = ""
        try { env = LaunchEnv.get("QTMESH_LANG") } catch (e) { env = "" }
        return env || argLang()
    }

    // Player's saved choice, then the launcher, then the OS, then English.
    function resolve(userChoice) {
        const chosen = matchCode(userChoice)
        if (chosen) return chosen
        const launcher = matchCode(launcherRaw())
        if (launcher) return launcher
        return matchCode(Qt.locale().name) || "en"
    }

    // What Auto resolves to, ignoring the in-game choice.
    function autoCode() {
        return matchCode(launcherRaw()) || matchCode(Qt.locale().name) || "en"
    }

    function languageName(code) {
        for (let i = 0; i < languages.length; ++i)
            if (languages[i].code === code) return languages[i].name
        return code
    }

    function has(key) { return En.strings[key] !== undefined }

    function tr(key, args) {
        const table = tables[language] || En.strings
        let s = table[key]
        if (s === undefined) s = En.strings[key]
        if (s === undefined) return key                    // visible fallback: the key itself
        if (args) for (const k in args) s = s.split("{" + k + "}").join(String(args[k]))
        return s
    }

    // mission texts may be keys or literal strings (older definitions): keys resolve, literals pass
    function trOr(keyOrText, args) { return has(keyOrText) ? tr(keyOrText, args) : keyOrText }

    function setLanguage(code) { if (tables[code]) language = code }

    function fmtTime(seconds) {
        const s = Math.max(0, Math.floor(seconds)), m = Math.floor(s / 60), r = s % 60
        return m + ":" + (r < 10 ? "0" : "") + r
    }
}
