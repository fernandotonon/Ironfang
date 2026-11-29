import QtQuick
import "scripts/Dialogue.js" as Dialogue
import "config/characters.js" as Characters

Rectangle {
    id: panel
    property Item toggleButton: null
    property real textScale: 1
    property string assetBase: ""
    property var state: Dialogue.create()
    property int revision: 0
    readonly property var line: { void revision; return Dialogue.current(state) }
    readonly property bool hasLines: line !== null
    readonly property bool canGoBack: { void revision; return Dialogue.canGoBack(state) }
    function enqueue(action) { Dialogue.enqueue(state, action); revision++ }
    function clear() { state = Dialogue.create(); revision++ }
    signal lineFinished(string key)
    function advance() {
        const key = state.index < 0 && state.pending.length ? state.pending[0].text : ""
        Dialogue.advance(state); revision++
        if (key) lineFinished(key)
    }
    function openHistory() { Dialogue.openHistory(state); revision++ }
    function previous() { Dialogue.previous(state); revision++ }
    function dismiss() {
        const keys = state.pending.map(entry => entry.text)
        Dialogue.dismiss(state); revision++
        for (const key of keys) lineFinished(key)
    }
    // Observe the press first, then reject it so the actual HUD/battlefield control receives it.
    MouseArea {
        id: outsideArea
        parent: panel.parent
        anchors.fill: parent
        z: 1000
        visible: panel.visible && panel.hasLines
        acceptedButtons: Qt.AllButtons
        onPressed: (mouse) => {
            const inside = panel.contains(panel.mapFromItem(outsideArea, mouse.x, mouse.y))
            const onToggle = panel.toggleButton && panel.toggleButton.visible && panel.toggleButton.contains(
                panel.toggleButton.mapFromItem(outsideArea, mouse.x, mouse.y))
            if (!inside && !onToggle) panel.dismiss()
            mouse.accepted = false
        }
    }
    readonly property string portraitPath: line ? Characters.portrait(line.speaker) : ""
    height: Math.max(124, dialogueContent.implicitHeight + 20)
    color: "#f2181c20"; border.color: "#b58c45"; radius: 8
    // This panel consumes only its own rectangle; battlefield orders elsewhere remain available.
    MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons }
    Rectangle {
        id: portrait
        anchors { left: parent.left; top: parent.top; bottom: parent.bottom; margins: 8 }
        width: 86; radius: 6; color: "#393b30"; border.color: "#7a5a2a"
        Image {
            anchors.fill: parent; anchors.margins: 3
            source: panel.portraitPath ? (panel.assetBase ? panel.assetBase + panel.portraitPath : Qt.resolvedUrl(panel.portraitPath)) : ""
            fillMode: Image.PreserveAspectCrop; asynchronous: true
        }
    }
    Column {
        id: dialogueContent
        anchors { left: portrait.right; right: parent.right; top: parent.top; leftMargin: 12; rightMargin: 12; topMargin: 10 }
        spacing: 6
        Text { text: panel.line ? Loc.trOr(panel.line.speaker) : ""; color: "#e0b24a"; font { pixelSize: 15 * panel.textScale; bold: true } }
        Text { id: words; width: parent.width; text: panel.line ? Loc.trOr(panel.line.text) : ""; color: "#f2e2c4"; font.pixelSize: 15 * panel.textScale; wrapMode: Text.WordWrap; lineHeight: 1.2 }
        Row {
            spacing: 12
            Repeater {
                model: [ { label: Loc.tr("common.back"), action: "back" }, { label: Loc.tr("dialogue.next"), action: "next" }, { label: Loc.tr("dialogue.dismiss"), action: "dismiss" } ]
                Rectangle {
                    required property var modelData
                    objectName: "dialogue-" + modelData.action
                    width: Math.max(74, buttonText.implicitWidth + 20); height: 32; radius: 4
                    visible: modelData.action !== "back" || panel.canGoBack
                    color: actionMouse.pressed ? "#78562c" : "#3c3021"; border.color: "#80623b"
                    Text { id: buttonText; anchors.centerIn: parent; text: modelData.label; color: "#f2e2c4"; font.pixelSize: 12 * panel.textScale }
                    MouseArea { id: actionMouse; anchors.fill: parent; onClicked: modelData.action === "back" ? panel.previous() : modelData.action === "next" ? panel.advance() : panel.dismiss() }
                }
            }
        }
    }
}
