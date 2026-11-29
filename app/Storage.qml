// Storage abstraction for saves and settings: string in, string out, keyed.
//   * default: QtCore Settings (desktop: platform-native QSettings location, atomic file writes;
//     WebAssembly: window.localStorage through Qt's WebLocalStorageFormat, synchronous)
//   * QtMesh Games (or tests) may install `adapter` = { read(key) -> string|null, write(key, str),
//     remove(key) } and take over persistence without the game noticing.
// Two independent keys are used by the game: "progress" (campaign, achievements, stats) and
// "settings" (user preferences) - docs/save-format.md.
import QtQuick
import QtCore

Item {
    id: root
    readonly property url saveLocation: {
        const argument = Qt.application.arguments.find(a => String(a).indexOf("--save-location=") === 0)
        return argument ? String(argument).substring(16) : ""
    }
    readonly property bool transientRun: String(saveLocation) === "" && Qt.application.arguments.some(a => ["--autotest-m3", "--autotest-tactics", "--steam-capture", "--capture-icons", "--checkpoint-save", "--checkpoint-load", "--benchmark40", "--autotest-campaign", "--smoke", "--autotest", "--autotest-m1", "--ui-shots", "--refine-shots"].indexOf(a) >= 0)
    property var transientData: ({})
    property var adapter: null
    readonly property bool usingAdapter: adapter !== null
    property string lastError: ""

    Component {
        id: settingsComp
        Settings { category: "ironfang"; location: root.saveLocation }
    }
    property var store: null
    function ensure() {
        if (store) return store
        if (!Qt.application.organization) Qt.application.organization = "QtMesh Games"
        if (!Qt.application.name || Qt.application.name === "ironfang") Qt.application.name = "Ironfang"
        store = settingsComp.createObject(root)
        return store
    }

    function read(key) {
        try {
            if (adapter) { const v = adapter.read(key); return v === undefined || v === null || v === "" ? null : String(v) }
            if (transientRun) return transientData[key] || null
            const s = ensure().value(key, "")
            return s === undefined || s === null || s === "" ? null : String(s)
        } catch (e) { lastError = String(e); return null }
    }

    function write(key, text) {
        try {
            if (adapter) { if (adapter.write(key, text) === false) { lastError = "storage adapter rejected write"; return false }; return true }
            if (transientRun) { transientData[key] = text; return true }
            const s = ensure(); s.setValue(key, text); s.sync(); return true
        } catch (e) { lastError = String(e); return false }
    }

    function remove(key) {
        try {
            if (adapter) { adapter.remove(key); return true }
            if (transientRun) { delete transientData[key]; return true }
            const s = ensure(); s.setValue(key, ""); s.sync(); return true
        } catch (e) { lastError = String(e); return false }
    }
}
