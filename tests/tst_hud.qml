import QtQuick
import QtTest
import "../app" as Game

TestCase {
    name: "HudQueue"
    visible: true
    width: 1280; height: 800
    QtObject {
        id: producer
        property bool isBuilding: true
        property bool isUnit: false
        property string typeId: "test_producer"
        property string team: "player"
        property var typeDef: ({})
        property var stats: ({produces: ["test_unit"]})
        property var queue: ({items: [], maxLength: 5})
        property real hp: 100
        property real maxHp: 100
        property bool productionEnabled: true
        property var rally: null
        property var rallyTarget: null
        property int rallyRev: 0
    }
    QtObject {
        id: fakeGame
        property var keyBindings: ({up:87,left:65,down:83,right:68,pause:80})
        property int tick: 0
        property bool abilitiesEnabled: false
        property var selectedPlayerUnits: []
        function unitRank(unit) { return 0 }
        property string assetBase: ""
        property real mapSize: 64
        property point cameraMapPoint: Qt.point(32, 32)
        property var units: []
        property var buildings: []
        function queueLength(p) { void tick; return p.queue.items.length }
        function queueProgress(p) { void tick; return 0.1 }
        function entityName(p) { return "Producer" }
        function unitName(id) { return "Unit" }
        function unitCost(id) { return 10 }
        function unitBuildTime(id) { return 5 }
    }
    Game.Hud { id: hud; anchors.fill: parent; game: fakeGame; selection: [producer]; iron: 100 }
    function test_production_queue_updates_without_reselection() {
        const row = findChild(hud, "productionQueue")
        verify(row !== null)
        compare(row.visible, false)
        producer.queue.items.push("test_unit")
        fakeGame.tick++
        compare(hud.queueSignature, "test_unit")
        tryCompare(row, "visible", true)
        producer.queue.items.pop()
        fakeGame.tick++
        tryCompare(row, "visible", false)
        compare(hud.queueSignature, "")
    }
}
