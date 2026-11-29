import QtQuick

Item {
    id: page
    property real textScale: 1
    property string assetBase: ""
    signal continueRequested()
    Column {
        anchors.centerIn: parent
        width: Math.min(800, page.width - 60)
        spacing: 14
        Text {
            width: parent.width; text: Loc.tr("epilogue.title"); wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter; color: "#e0b24a"; font { pixelSize: 25 * page.textScale; bold: true }
        }
        Image {
            width: Math.min(parent.width, page.height * 0.42 * 16 / 9); height: width * 9 / 16
            anchors.horizontalCenter: parent.horizontalCenter
            source: page.assetBase ? page.assetBase + "assets/runtime/illustrations/epilogue-v1.jpg" : Qt.resolvedUrl("assets/runtime/illustrations/epilogue-v1.jpg")
            fillMode: Image.PreserveAspectFit; asynchronous: true
        }
        Text {
            width: parent.width; text: Loc.tr("epilogue.text"); color: "#f2e2c4"
            font.pixelSize: 15 * page.textScale; wrapMode: Text.WordWrap; lineHeight: 1.25
        }
        Rectangle {
            width: Math.max(240, label.implicitWidth + 32); height: 46; radius: 5
            anchors.horizontalCenter: parent.horizontalCenter
            color: mouse.pressed ? "#78582c" : "#40301d"; border.color: "#c9973b"
            Text { id: label; anchors.centerIn: parent; text: Loc.tr("epilogue.results"); color: "#f2e2c4"; font.pixelSize: 16 * page.textScale }
            MouseArea { id: mouse; anchors.fill: parent; onClicked: page.continueRequested() }
        }
    }
}
