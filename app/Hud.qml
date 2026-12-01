// In-match HUD: resources + objective (top), selection panel (bottom-left), actions (bottom-right).
import QtQuick
import "config/assets.js" as Assets
import "config/balance.js" as Balance
import "scripts/Controls.js" as Controls

Item {
    id: hud
    property real textScale: 1
    property var game: null                  // IronfangGame
    property var selection: []
    property real iron: 0
    property string objective: ""            // active primary objective (one line, top bar)
    property var objectiveRows: []           // all visible objectives: {text, state, optional, current, target, showCount}
    property string message: ""
    property real fps: 0
    property bool showFps: false
    property int enemyWave: 0
    property real matchTime: 0
    property string title: ""
    property string tutorialText: ""
    property string tutorialHighlight: ""
    property int tutorialIndex: 0
    property int tutorialTotal: 0
    signal skipTutorialRequested()

    signal produceRequested(var building, string typeId)
    signal cancelProductionRequested(var building)
    signal pauseRequested()
    signal abilityRequested(string typeId)
    signal stopRequested()
    signal returnIronRequested()
    signal deselectRequested()
    signal selectArmyRequested()
    signal selectWorkersRequested()
    signal homeRequested()
    readonly property real bottomPanelHeight: Math.max(selPanel.visible ? selPanel.height : 0, actionPanel.visible ? actionPanel.height : 0, 142)
    property bool touchMode: false
    property alias dialogueLogItem: dialogueLogButton
    signal dialogueLogRequested()
    readonly property var selectionGroups: {
        const result = []
        for (const entity of selection) {
            let group = result.find(g => g.typeId === entity.typeId)
            if (!group) { group = {typeId: entity.typeId, count: 0}; result.push(group) }
            group.count++
        }
        return result
    }

    readonly property color gold: "#e0b24a"
    readonly property color ink: "#f2e2c4"
    readonly property color faint: "#9aa0a6"
    readonly property color panel: "#d21b1d22"
    readonly property color edge: "#7a5a2a"

    readonly property var primary: selection.length ? selection[0] : null
    readonly property bool buildingSelected: primary !== null && primary.isBuilding === true && primary.team === "player"
    readonly property string queueSignature: buildingSelected && primary.queue ? (void game.tick, primary.queue.items.join("|")) : ""
    readonly property int workersSelected: {
        let n = 0; for (const u of selection) if (u.isUnit && u.typeId === "goblin_worker") n++; return n
    }

    component HudButton: Rectangle {
        id: hb
        property string label: ""
        property string sub: ""
        property string iconSource: ""
        property bool usable: true
        property color tint: "#3b2d19"
        signal clicked()
        width: Math.max(hud.touchMode ? 100 : 88, Math.max(lbl.implicitWidth, subLabel.visible ? subLabel.implicitWidth : 0) + (iconSource ? 48 : 20)); height: (sub !== "" ? 44 : 30) + (hud.touchMode ? 10 : 0); radius: 4
        color: !usable ? "#2a2420" : (ma.pressed ? "#7d5a2a" : (ma.containsMouse ? "#5a4222" : tint))
        border.color: usable ? "#c9973b" : "#5a4a3a"; border.width: 1
        opacity: usable ? 1 : 0.6
        Column {
            anchors.centerIn: parent; anchors.horizontalCenterOffset: hb.iconSource ? 16 : 0; spacing: 1
            Text { id: lbl; text: hb.label; color: hud.ink; font.pixelSize: 12 * hud.textScale; anchors.horizontalCenter: parent.horizontalCenter }
            Text { id: subLabel; visible: hb.sub !== ""; text: hb.sub; color: hud.gold; font.pixelSize: 11 * hud.textScale; anchors.horizontalCenter: parent.horizontalCenter }
        }
        Image { visible: hb.iconSource !== ""; source: hb.iconSource; width: 30; height: 30; anchors { left: parent.left; leftMargin: 4; verticalCenter: parent.verticalCenter } fillMode: Image.PreserveAspectFit }
        MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; onClicked: if (hb.usable) hb.clicked() }
    }

    function iconUrl(typeId) {
        const path = Assets.icon(typeId)
        return path ? (game && game.assetBase ? game.assetBase + path : Qt.resolvedUrl(path)) : ""
    }

    function fmtTime(s) { const m = Math.floor(s / 60), r = Math.floor(s % 60); return m + ":" + (r < 10 ? "0" : "") + r }

    // ---- top bar ---------------------------------------------------------------------------
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top }
        height: 40
        color: hud.panel
        Row {
            id: topRow
            anchors { left: parent.left; verticalCenter: parent.verticalCenter; leftMargin: 14 }
            spacing: 22
            Row {
                id: ironRow
                spacing: 6
                Rectangle { width: 14; height: 14; radius: 3; color: "#8d8f96"; anchors.verticalCenter: parent.verticalCenter; border.color: "#c8cbd2" }
                Text { text: Loc.tr("hud.iron", { n: Math.floor(hud.iron) }); color: hud.ink; font.pixelSize: 16 * hud.textScale; font.bold: true }
                Image { visible: hud.game && hud.game.clanBuild && hud.game.clanBuild.includes("war_chest"); width: 22; height: 22; source: Qt.resolvedUrl("icons/clan/war_chest.png") }
                Text {
                    visible: hud.game && hud.game.clanBuild && hud.game.clanBuild.includes("war_chest")
                    text: Loc.tr("clan.deliveries", {n: hud.game ? hud.game.clanDeliveries : 0, total: Balance.clan.deliveries})
                    color: hud.gold; font.pixelSize: 12 * hud.textScale; anchors.verticalCenter: parent.verticalCenter
                }
            }
            Text { visible: hud.width >= 720; width: Math.max(40, hud.width - topRow.spacing * 3 - ironRow.width - 510); elide: Text.ElideRight; text: hud.objective; color: hud.gold; font.pixelSize: 13 * hud.textScale; anchors.verticalCenter: parent.verticalCenter }
            Text { text: hud.fmtTime(hud.matchTime) + (hud.enemyWave ? "   " + Loc.tr("hud.wave", { n: hud.enemyWave }) : ""); color: hud.faint; font.pixelSize: 12 * hud.textScale; anchors.verticalCenter: parent.verticalCenter }
            Text { visible: hud.showFps; text: "FPS " + hud.fps.toFixed(0); color: hud.faint; font.pixelSize: 12 * hud.textScale; anchors.verticalCenter: parent.verticalCenter }
        }
        HudButton {
            anchors { right: parent.right; top: parent.bottom; margins: 8 }
            visible: hud.game && hud.game.clanBuild && hud.game.clanBuild.includes("rally_banner")
            usable: hud.game && !hud.game.clanBanner && hud.game.phase === "playing"
            iconSource: visible ? Qt.resolvedUrl("icons/clan/rally_banner.png") : ""
            label: hud.game && hud.game.bannerPlacing ? Loc.tr("common.cancel") : Loc.tr("clan.rally_banner")
            sub: hud.game && hud.game.clanBanner ? Loc.tr("clan.banner_used") : ""
            onClicked: hud.game.toggleBanner()
        }
        Highlight { key: "hud:iron"; target: ironRow; x: topRow.x + ironRow.x - 6; y: topRow.y + ironRow.y - 4; width: ironRow.width + 12 }
        Row {
            anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 12 }
            spacing: 8
            HudButton { id: dialogueLogButton; label: Loc.tr("dialogue.log"); onClicked: hud.dialogueLogRequested() }
            HudButton { label: Loc.tr("hud.pause_key", {key: Controls.keyLabel(hud.game ? hud.game.keyBindings.pause : Controls.defaults.pause)}); onClicked: hud.pauseRequested() }
        }
    }

    // ---- message ----------------------------------------------------------------------------
    Text {
        anchors { horizontalCenter: parent.horizontalCenter; top: parent.top; topMargin: 52 }
        visible: hud.message !== ""
        text: hud.message; color: hud.gold; font.pixelSize: 14 * hud.textScale
        style: Text.Outline; styleColor: "#000000"
    }

    // ---- tutorial panel (top centre) -----------------------------------------------------------------
    Rectangle {
        visible: hud.tutorialText !== ""
        x: hud.width >= 900 ? hud.width - width - 14 : 14
        anchors { top: parent.top; topMargin: hud.width >= 900 ? (hud.message !== "" ? 78 : 52) : Math.max(52, objCol.y + objCol.height + 12) }
        width: hud.width >= 900 ? Math.max(220, Math.min(620, hud.width - objCol.width - 40)) : hud.width - 28; height: tutCol.implicitHeight + 20; radius: 6
        color: hud.panel; border.color: hud.gold; border.width: 1
        Column {
            id: tutCol
            anchors { left: parent.left; right: parent.right; top: parent.top; margins: 10 }
            spacing: 6
            Row {
                width: parent.width
                Text { text: Loc.tr("tutorial.step", { n: hud.tutorialIndex + 1, total: hud.tutorialTotal }); color: hud.gold; font.pixelSize: 11 * hud.textScale; font.bold: true; font.letterSpacing: 1; width: parent.width - 90 }
                Text {
                    text: Loc.tr("tutorial.skip"); color: hud.faint; font.pixelSize: 11 * hud.textScale; width: 90; horizontalAlignment: Text.AlignRight
                    MouseArea { anchors.fill: parent; anchors.margins: -6; cursorShape: Qt.PointingHandCursor; onClicked: hud.skipTutorialRequested() }
                }
            }
            Text { width: parent.width; text: hud.tutorialText; color: hud.ink; font.pixelSize: 14 * hud.textScale; wrapMode: Text.WordWrap; lineHeight: 1.25 }
        }
    }
    // pulsing frame around a HUD element; `target` = a sibling (positioner children cannot anchor)
    component Highlight: Rectangle {
        property string key: ""
        property Item target: parent
        visible: hud.tutorialHighlight === key
        x: target === parent ? -4 : target.x - 4; y: target === parent ? -4 : target.y - 4
        width: target.width + 8; height: target.height + 8
        radius: 8; color: "transparent"; border.color: hud.gold; border.width: 2; z: 5
        SequentialAnimation on opacity { running: visible; loops: Animation.Infinite; NumberAnimation { from: 0.25; to: 1; duration: 600 } NumberAnimation { from: 1; to: 0.25; duration: 600 } }
    }

    // ---- objectives panel (top-left, under the bar) ---------------------------------------------
    Highlight { key: "hud:objectives"; target: objCol; visible: hud.tutorialHighlight === key && objCol.visible }
    Column {
        id: objCol
        visible: hud.objectiveRows.length > 0
        anchors { left: parent.left; top: parent.top; topMargin: 48; leftMargin: 14 }
        spacing: 3
        Repeater {
            model: hud.objectiveRows
            Row {
                required property var modelData
                spacing: 6
                Text {
                    text: modelData.state === "complete" ? "✓" : modelData.state === "failed" ? "✗" : "◦"
                    color: modelData.state === "complete" ? "#5fae3c" : modelData.state === "failed" ? "#c9432e" : hud.gold
                    font.pixelSize: 12 * hud.textScale; font.bold: true; width: 12
                    style: Text.Outline; styleColor: "#000000"
                }
                Text {
                    text: (modelData.optional ? Loc.tr("objective.optional_prefix") + " " : "") + Loc.trOr(modelData.text, modelData.textArgs)
                          + (modelData.showCount ? "  " + modelData.current + " / " + modelData.target : "")
                    color: modelData.state === "active" ? (modelData.optional ? hud.faint : hud.ink) : "#8b9096"
                    font.pixelSize: 12 * hud.textScale
                    width: Math.min(340, hud.width * 0.4); wrapMode: Text.WordWrap
                    font.strikeout: modelData.state === "failed"
                    style: Text.Outline; styleColor: "#000000"
                }
            }
        }
    }

    TacticalMap {
        game: hud.game
        anchors { left: parent.left; bottom: parent.bottom; leftMargin: 12; bottomMargin: hud.bottomPanelHeight + (hud.selection.length > 1 ? 68 : 24) }
        visible: hud.width >= 900
    }

    // ---- selection panel --------------------------------------------------------------------
    Rectangle {
        id: selPanel
        visible: hud.selection.length > 0
        anchors { left: parent.left; bottom: parent.bottom; margins: 10 }
        width: Math.min(340, hud.width * 0.43); height: 142
        color: hud.panel; radius: 6; border.color: hud.edge
        Highlight { key: "hud:selection" }
        Row {
            anchors { fill: parent; margins: 10 }
            spacing: 10
            Rectangle {      // portrait
                width: 64; height: 64; radius: 5
                color: hud.primary && hud.primary.typeDef ? hud.primary.typeDef.portrait || "#555" : "#555"
                border.color: hud.edge
                Image {
                    anchors.fill: parent; anchors.margins: 2
                    source: hud.primary ? hud.iconUrl(hud.primary.typeId) : ""
                    fillMode: Image.PreserveAspectFit
                }
            }
            Column {
                spacing: 4
                Text {
                    text: hud.selection.length > 1
                          ? Loc.tr("hud.units_selected", { n: hud.selection.length })
                          : (hud.primary ? hud.game.entityName(hud.primary) : "")
                    width: Math.max(80, selPanel.width - 94); elide: Text.ElideRight
                    color: hud.ink; font.pixelSize: 15 * hud.textScale; font.bold: true
                }
                Text {
                    visible: hud.selection.length === 1 && hud.primary && hud.primary.maxHp > 0
                    text: hud.primary ? Loc.tr("hud.hp", { hp: Math.ceil(hud.primary.hp), max: hud.primary.maxHp }) : ""
                    color: hud.ink; font.pixelSize: 12 * hud.textScale
                }
                Rectangle {
                    visible: hud.selection.length === 1 && hud.primary && hud.primary.maxHp > 0
                    width: Math.max(80, selPanel.width - 94); height: 8; radius: 3; color: "#2a2620"
                    Rectangle {
                        width: parent.width * (hud.primary && hud.primary.maxHp > 0 ? hud.primary.hp / hud.primary.maxHp : 0)
                        height: parent.height; radius: 3
                        color: parent.width > 0 && hud.primary && hud.primary.hp / hud.primary.maxHp > 0.5 ? "#5fae3c" : (hud.primary && hud.primary.hp / hud.primary.maxHp > 0.25 ? "#d9a63b" : "#c9432e")
                    }
                }
                Text {
                    visible: !!(hud.primary && hud.primary.isUnit && hud.game && hud.game.unitRank(hud.primary) > 0)
                    text: visible ? "★".repeat(hud.game.unitRank(hud.primary)) + " " + Loc.tr("rank." + hud.game.unitRank(hud.primary)) : ""
                    color: hud.gold; font.pixelSize: 11 * hud.textScale
                }
                Text {
                    text: {
                        const p = hud.primary
                        if (!p) return ""
                        if (p.isBuilding) {
                            if (p.stats && p.stats.resource) return Loc.tr("hud.iron_left", { n: Math.floor(p.iron) })
                            void hud.game.tick; void p.rallyRev
                            const rally = p.rallyTarget ? Loc.tr("hud.rally_deposit") : (p.rally ? Loc.tr("hud.rally_point") : Loc.tr("hud.rally_none"))
                            if (p.queue && p.queue.items.length) return Loc.tr("hud.producing", { list: p.queue.items.map(t => hud.game.unitName(t)).join(", ") }) + "\n" + rally
                            if (p.productionEnabled === false) return Loc.tr("hud.not_operational")
                            return p.team === "enemy" ? Loc.tr("hud.hostile_structure") : (p.team === "player" && p.queue ? Loc.tr("hud.idle") + " · " + rally : Loc.tr("hud.idle"))
                        }
                        if (p.typeId === "goblin_worker") return p.gatherState !== "idle" ? Loc.tr("hud.gathering", { n: p.carried }) : (p.carried ? Loc.tr("hud.carrying", { n: p.carried }) : Loc.tr("hud.idle"))
                        if (p.order === "escort") return Loc.tr("orders.escorting")
                        if (p.order === "attackMove") return Loc.tr("orders.advancing")
                        return p.order === "attack" ? Loc.tr("hud.attacking") : (p.path && p.path.length ? Loc.tr("hud.moving") : Loc.tr("hud.idle"))
                    }
                    width: Math.max(80, selPanel.width - 94); wrapMode: Text.WordWrap; maximumLineCount: 3; elide: Text.ElideRight
                    color: hud.faint; font.pixelSize: 12 * hud.textScale
                }
            }
        }
    }

    Row {
        visible: hud.selection.length > 1
        anchors { left: selPanel.left; bottom: selPanel.top; bottomMargin: 6 }
        spacing: 4
        Repeater {
            model: hud.selectionGroups
            Rectangle {
                required property var modelData
                width: 58; height: 42; color: "#e31b1d22"; radius: 4; border.color: hud.edge
                Image { anchors { left: parent.left; top: parent.top; bottom: parent.bottom; margins: 3 } width: 34; source: hud.iconUrl(modelData.typeId); fillMode: Image.PreserveAspectFit }
                Text { anchors { right: parent.right; rightMargin: 5; verticalCenter: parent.verticalCenter } text: modelData.count; color: hud.ink; font.bold: true }
                MouseArea { anchors.fill: parent; onClicked: hud.game.setSelection(hud.selection.filter(e => e.typeId === modelData.typeId)) }
            }
        }
    }

    // ---- action panel -----------------------------------------------------------------------
    Rectangle {
        id: actionPanel
        visible: hud.buildingSelected && hud.primary.stats && hud.primary.stats.produces && hud.primary.stats.produces.length > 0
                 || (hud.game && hud.game.selectedPlayerUnits.length > 0)
        anchors { right: parent.right; bottom: parent.bottom; margins: 10 }
        width: Math.min(500, hud.width * 0.53); height: Math.max(142, actionContent.implicitHeight + 20)
        color: hud.panel; radius: 6; border.color: hud.edge
        Highlight { key: "hud:produce" }
        Column {
            id: actionContent
            anchors { left: parent.left; right: parent.right; top: parent.top; margins: 10 }
            spacing: 6
            Text {
                text: hud.buildingSelected ? Loc.tr("hud.produce") : Loc.tr("hud.orders")
                color: hud.gold; font.pixelSize: 12 * hud.textScale; font.bold: true
            }
            Flow {
                width: parent.width; spacing: 6
                Repeater {
                    model: hud.buildingSelected && hud.primary.stats.produces ? hud.primary.stats.produces : []
                    HudButton {
                        required property string modelData
                        iconSource: hud.iconUrl(modelData)
                        label: hud.game ? hud.game.unitName(modelData) : modelData
                        sub: hud.game ? Loc.tr("hud.cost", { iron: hud.game.unitCost(modelData), s: hud.game.unitBuildTime(modelData) }) : ""
                        usable: hud.game ? hud.iron >= hud.game.unitCost(modelData) && hud.primary.productionEnabled !== false && (void hud.game.tick, hud.primary.queue.items.length < hud.primary.queue.maxLength) : false
                        onClicked: hud.produceRequested(hud.primary, modelData)
                    }
                }
                Repeater {
                    model: hud.game && hud.game.abilitiesEnabled && !hud.buildingSelected ? hud.selectionGroups.filter(g => hud.selection.some(u => u.isUnit && u.team === "player" && u.typeId === g.typeId)) : []
                    HudButton {
                        required property var modelData
                        readonly property var definition: hud.game.abilityDefinition(modelData.typeId)
                        readonly property var status: hud.game.abilityStatus(modelData.typeId)
                        iconSource: hud.iconUrl(modelData.typeId)
                        label: definition ? Loc.tr("ability." + definition.id) : ""
                        sub: Loc.tr(status.reason, {s: status.seconds, heal: definition.heal || 0, cost: definition.cost || 0, duration: definition.duration || 0, damage: definition.damage || 0, radius: definition.radius || 0, percent: Math.round(100 * (definition.damageTaken !== undefined ? 1 - definition.damageTaken : definition.bonusDamage || 0))})
                        usable: status.ready
                        onClicked: hud.abilityRequested(modelData.typeId)
                    }
                }
                HudButton {
                    visible: hud.game && !hud.buildingSelected && hud.game.selectedPlayerUnits.some(u => u.typeId !== "goblin_worker")
                    label: Loc.tr("orders.attack_move", {key: Controls.keyLabel(hud.game ? hud.game.keyBindings.attackMove : Controls.defaults.attackMove)})
                    tint: hud.game && hud.game.attackMoveArmed ? "#78562c" : "#3b2d19"
                    onClicked: hud.game.armAttackMove()
                }
                HudButton { visible: hud.workersSelected > 0 && !hud.buildingSelected; label: Loc.tr("hud.return_iron"); onClicked: hud.returnIronRequested() }
                HudButton { visible: hud.game && hud.game.selectedPlayerUnits.length > 0 && !hud.buildingSelected; label: Loc.tr("hud.stop", {key: Controls.keyLabel(hud.game ? hud.game.keyBindings.stop : Controls.defaults.stop)}); onClicked: hud.stopRequested() }
            }
            Row {
                objectName: "productionQueue"
                visible: hud.buildingSelected && hud.primary.queue && hud.game.queueLength(hud.primary) > 0
                spacing: 5
                Repeater {
                    model: hud.queueSignature ? hud.queueSignature.split("|") : []
                    Rectangle {
                        required property string modelData
                        required property int index
                        width: 30; height: 30; radius: 3
                        color: "#292923"; border.color: index === 0 ? hud.gold : hud.edge
                        Image { anchors.fill: parent; anchors.margins: 2; source: hud.iconUrl(modelData); fillMode: Image.PreserveAspectFit }
                    }
                }
            }
            // production progress
            Row {
                visible: hud.buildingSelected && hud.primary.queue && hud.game.queueLength(hud.primary) > 0
                spacing: 8
                Rectangle {
                    width: Math.max(40, actionPanel.width - 205); height: 10; radius: 3; color: "#2a2620"; anchors.verticalCenter: parent.verticalCenter
                    Rectangle {
                        width: parent.width * (hud.game && hud.primary && hud.primary.queue ? hud.game.queueProgress(hud.primary) : 0)
                        height: parent.height; radius: 3; color: hud.gold
                    }
                }
                Text {
                    text: hud.primary && hud.primary.queue ? Loc.tr("hud.queued", { n: hud.game.queueLength(hud.primary) }) : ""
                    color: hud.faint; font.pixelSize: 11 * hud.textScale; anchors.verticalCenter: parent.verticalCenter
                }
                HudButton { label: Loc.tr("common.cancel"); height: 22; width: 60; onClicked: hud.cancelProductionRequested(hud.primary) }
            }
        }
    }

    Text {
        visible: !hud.touchMode
        anchors { horizontalCenter: parent.horizontalCenter; bottom: parent.bottom; bottomMargin: 6 }
        text: Loc.tr("hud.hint_mouse", {up: Controls.keyLabel(hud.game ? hud.game.keyBindings.up : Controls.defaults.up), left: Controls.keyLabel(hud.game ? hud.game.keyBindings.left : Controls.defaults.left), down: Controls.keyLabel(hud.game ? hud.game.keyBindings.down : Controls.defaults.down), right: Controls.keyLabel(hud.game ? hud.game.keyBindings.right : Controls.defaults.right)})
        color: "#6f7580"; font.pixelSize: 10 * hud.textScale
    }

    // ---- quick-select toolbar (always on): army / workers / clear / home camera -------------------
    Column {
        anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 8 }
        spacing: hud.touchMode ? 8 : 6
        component TouchButton: Rectangle {
            id: tb
            property string label: ""
            property string icon: ""
            signal clicked()
            width: hud.touchMode ? 64 : 56; height: hud.touchMode ? 56 : 48; radius: 8
            color: ma.pressed ? "#7d5a2a" : "#cc2b2418"; border.color: "#c9973b"; border.width: 1
            Column {
                anchors.centerIn: parent; spacing: 2
                Text { text: tb.icon; color: hud.gold; font.pixelSize: (hud.touchMode ? 20 : 16) * hud.textScale; anchors.horizontalCenter: parent.horizontalCenter }
                Text { text: tb.label; color: hud.ink; font.pixelSize: (hud.touchMode ? 11 : 10) * hud.textScale; anchors.horizontalCenter: parent.horizontalCenter }
            }
            MouseArea { id: ma; anchors.fill: parent; onClicked: tb.clicked() }
        }
        TouchButton { icon: "⚔"; label: Loc.tr("hud.touch_army"); onClicked: hud.selectArmyRequested() }
        TouchButton { icon: "⛏"; label: Loc.tr("hud.touch_workers"); onClicked: hud.selectWorkersRequested() }
        TouchButton { icon: "✕"; label: Loc.tr("hud.touch_deselect"); onClicked: hud.deselectRequested() }
        TouchButton { icon: "⌂"; label: Loc.tr("hud.touch_home"); onClicked: hud.homeRequested() }
    }
    Text {
        visible: hud.touchMode
        anchors { horizontalCenter: parent.horizontalCenter; bottom: parent.bottom; bottomMargin: 6 }
        text: hud.selection.length ? Loc.tr("hud.hint_touch_selected") : Loc.tr("hud.hint_touch")
        color: "#8b9096"; font.pixelSize: 11 * hud.textScale
    }
}
