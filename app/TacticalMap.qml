import QtQuick

Rectangle {
    id: map
    property var game: null
    width: 164; height: 164; radius: 5
    color: "#f01b1d22"; border.color: "#7a5a2a"
    Canvas {
        id: canvas
        anchors.fill: parent; anchors.margins: 7
        onPaint: {
            if (!map.game) return
            const ctx = getContext("2d"), g = map.game, size = g.mapSize
            ctx.reset()
            ctx.fillStyle = "#403d32"; ctx.fillRect(0, 0, width, height)
            for (const b of g.buildings) {
                if (!b.alive) continue
                const x = b.x / size * width, y = b.z / size * height
                const resource = b.stats && b.stats.resource
                ctx.fillStyle = resource ? "#b5b6aa" : b.team === "enemy" ? "#d27058" : b.team === "player" ? "#ddbe72" : "#68624c"
                ctx.fillRect(x - 3, y - 3, 6, 6)
            }
            for (const u of g.units) {
                if (!u.alive) continue
                const x = u.x / size * width, y = u.z / size * height
                ctx.fillStyle = u.team === "enemy" ? "#ee886b" : u.team === "neutral" ? "#9a9d8e" : "#f1db93"
                ctx.beginPath()
                if (u.team === "enemy") { ctx.moveTo(x, y - 3); ctx.lineTo(x + 3, y + 3); ctx.lineTo(x - 3, y + 3); ctx.closePath() }
                else ctx.arc(x, y, u.selected ? 3 : 2, 0, Math.PI * 2)
                ctx.fill()
            }
            const camera = g.cameraMapPoint
            ctx.strokeStyle = "#e9e0c8"; ctx.lineWidth = 1
            ctx.strokeRect(camera.x / size * width - 17, camera.y / size * height - 12, 34, 24)
        }
        MouseArea {
            anchors.fill: parent
            function navigate(mouse) { if (map.game) map.game.navigateMap(Math.max(0, Math.min(1, mouse.x / width)), Math.max(0, Math.min(1, mouse.y / height))) }
            onPressed: (mouse) => navigate(mouse)
            onPositionChanged: (mouse) => { if (pressed) navigate(mouse) }
        }
    }
    Timer { interval: 250; repeat: true; running: map.visible; onTriggered: canvas.requestPaint() }
}
