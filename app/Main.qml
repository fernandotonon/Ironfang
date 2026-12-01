// Ironfang: The Broken Crown - desktop / own-WASM-build entry point.
// Built with Clayground. Forged with QtMeshEditor.
import QtQuick
import QtQuick.Window

Window {
    id: win
    readonly property bool narrowCapture: Qt.application.arguments.includes("--narrow-window")
    width: narrowCapture ? 480 : Qt.application.arguments.indexOf("--small-window") >= 0 ? 960 : 1280
    height: Qt.application.arguments.indexOf("--steam-capture") >= 0 ? 720 : Qt.application.arguments.indexOf("--small-window") >= 0 ? 640 : 800
    minimumWidth: narrowCapture || Qt.platform.os === "wasm" ? 0 : 960
    minimumHeight: Qt.platform.os === "wasm" ? 0 : 640
    visible: true
    color: "#14161a"
    title: "Ironfang: The Broken Crown"

    // Clayground convention: every clay_app is a headless ctest smoke test (QT_QPA_PLATFORM=minimal);
    // loading without warnings is the pass criterion, so quit right after the scene is up.
    Component.onCompleted: if (Qt.platform.pluginName === "minimal") Qt.quit()

    IronfangGame {
        anchors.fill: parent
        focus: true
    }
}
