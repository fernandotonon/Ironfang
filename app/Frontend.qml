// Frontend: every screen outside the match - main menu, campaign map, briefing, results,
// settings, credits, pause. Pure presentation over `progress` / `settings` documents and the
// game's counters; it emits requests, the game (IronfangGame) acts and saves.
// `screen`: menu | campaign | briefing | results | settings | credits | paused | ""
import QtQuick
import "scripts/Campaign.js" as Campaign
import "scripts/Clan.js" as Clan
import "scripts/Mission.js" as Mission
import "config/balance.js" as Balance
import "scripts/Controls.js" as Controls

Item {
    id: fe
    property var game: null
    property var progress: null              // Save progress document
    property var settings: null              // Save settings document
    property string screen: "menu"
    property string upgradesReturn: "campaign"
    function openUpgrades() { upgradesReturn = screen; screen = "upgrades" }
    function clanIcon(id, locked) {
        return Qt.resolvedUrl("icons/clan/" + id + (locked ? "-locked" : "") + ".png")
    }
    function clanEffect(id) {
        const c = Balance.clan
        const percent = fraction => Math.round(fraction * 100)
        return Loc.tr("clan.effect." + id, {
            carry: percent(c.carry), speed: percent(c.loadedSpeed),
            scrap: Math.max(1, Math.round(Balance.units.goblin_worker.carry * c.scrapFraction)),
            deliveries: c.deliveries, bonus: Balance.units.orc_warrior.cost * c.chestFraction,
            front: percent(c.frontalReduction), arc: c.frontalArc, stance: percent(c.stanceReduction), still: c.stanceSeconds,
            lengths: c.advanceLengths, stun: c.staggerSeconds, cooldown: c.breakthroughCooldown,
            rally: percent(c.bannerSpeed), duration: c.bannerSeconds, radius: c.bannerLengths
        })
    }
    property string remappingAction: ""
    readonly property real textScale: game ? game.uiTextScale : 1
    onScreenChanged: if (screen !== "settings") remappingAction = ""
    Keys.onPressed: (event) => {
        if (!remappingAction) { event.accepted = false; return }
        if (event.key === Qt.Key_Escape) remappingAction = ""
        else if (Controls.keyLabel(event.key)) {
            settings.controls.keyBindings = Controls.assign(settings.controls.keyBindings, remappingAction, event.key)
            remappingAction = ""; settingsEdited()
        }
        event.accepted = true
        if (!remappingAction && game) game.forceActiveFocus()
    }
    property string selectedMission: ""      // campaign map -> briefing
    property string selectedDifficulty: progress ? progress.campaign.lastDifficulty : "warrior"
    property var lastResult: null            // set by the game after a match
    property int progressRev: 0              // bump to refresh bindings on the plain progress object
    visible: screen !== ""

    signal startMissionRequested(string missionId, string difficulty)
    signal resumeRequested()
    signal checkpointResumeRequested()
    signal restartRequested()
    signal quitToMenuRequested()
    signal showcaseRequested()
    signal exitRequested()
    signal settingsEdited()
    signal resetProgressRequested()

    readonly property color gold: "#e0b24a"
    readonly property color ink: "#f2e2c4"
    readonly property color faint: "#9aa0a6"
    readonly property color dim: "#6f7580"
    readonly property color red: "#c9432e"
    readonly property color green: "#5fae3c"
    readonly property color panel: "#e61b1d22"
    readonly property color edge: "#7a5a2a"
    readonly property bool desktop: Qt.platform.os !== "wasm"

    function medalColor(m) { return m === "gold" ? "#e6c14a" : m === "steel" ? "#b8c4d0" : m === "iron" ? "#8d8f96" : dim }
    function medalName(m) { return m ? Loc.tr("medal." + m) : Loc.tr("medal.none") }
    function difficultyName(d) { return Loc.tr("difficulty." + d) }
    function missionTitle(info) { return info ? Loc.tr(info.titleKey) : "" }
    function loadedMission(id) {
        const info = Campaign.info(id)
        if (!info || !info.definition) return null
        try { return Mission.load(info.definition, selectedDifficulty) } catch (e) { console.warn("briefing:", e); return null }
    }
    readonly property var briefingMission: (void progressRev, void selectedDifficulty, loadedMission(selectedMission))
    readonly property var briefingInfo: Campaign.info(selectedMission)

    Rectangle { anchors.fill: parent; color: fe.screen === "paused" || fe.screen === "results" ? "#a814161a" : "#f214161a" }
    Image {
        anchors.fill: parent
        visible: ["menu", "campaign", "upgrades", "settings", "credits"].indexOf(fe.screen) >= 0
        readonly property string art: "assets/runtime/illustrations/" + (fe.screen === "menu" ? "m2_stolen_mine" : "m6_traitors_gate") + "-v1.jpg"
        source: fe.game && fe.game.assetBase ? fe.game.assetBase + art : Qt.resolvedUrl(art)
        fillMode: Image.PreserveAspectCrop; asynchronous: true; opacity: 0.22
    }
    MouseArea { anchors.fill: parent; hoverEnabled: true; acceptedButtons: Qt.AllButtons; onWheel: (w) => w.accepted = true }

    // ---- shared components -------------------------------------------------------------------
    component MenuButton: Rectangle {
        id: mb
        property string label: ""
        property string note: ""
        property bool primary: false
        property bool usable: true
        signal clicked()
        activeFocusOnTab: fe.screen === "upgrades" && usable
        Keys.onSpacePressed: if (usable) clicked()
        Keys.onReturnPressed: if (usable) clicked()
        width: 320; height: note !== "" ? 34 + noteText.implicitHeight + 10 : 42; radius: 5
        color: !usable ? "#221f1c" : ma.pressed ? "#7d5a2a" : (ma.containsMouse ? "#5a4222" : (primary ? "#4a3620" : "#2b2418"))
        border.color: !usable ? "#4a4038" : primary || activeFocus ? fe.gold : fe.edge; border.width: activeFocus ? 2 : 1
        opacity: usable ? 1 : 0.75
        Column {
            anchors.centerIn: parent; spacing: 2; width: mb.width - 24
            Text { width: parent.width; horizontalAlignment: Text.AlignHCenter; fontSizeMode: Text.HorizontalFit; minimumPixelSize: 11; text: mb.label; color: mb.usable ? fe.ink : fe.dim; font.pixelSize: 15 * fe.textScale; font.letterSpacing: 1 }
            Text { id: noteText; visible: mb.note !== ""; width: parent.width; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap; text: mb.note; color: fe.dim; font.pixelSize: 11 * fe.textScale; lineHeight: 1.1 }
        }
        MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; enabled: mb.usable; onClicked: mb.clicked() }
    }
    component Heading: Text { color: fe.gold; font.pixelSize: 40 * fe.textScale; font.bold: true; font.letterSpacing: 6; anchors.horizontalCenter: parent.horizontalCenter; horizontalAlignment: Text.AlignHCenter }
    component Body: Text { color: fe.ink; font.pixelSize: 14 * fe.textScale; wrapMode: Text.WordWrap; lineHeight: 1.3 }
    component Small: Text { color: fe.faint; font.pixelSize: 12 * fe.textScale; wrapMode: Text.WordWrap }
    component Footer: Text {
        anchors { horizontalCenter: parent.horizontalCenter; bottom: parent.bottom; bottomMargin: 14 }
        text: Loc.tr("credits.footer"); color: fe.dim; font.pixelSize: 12 * fe.textScale
    }
    component Slider: Item {
        id: sl
        property real value: 0.5
        property real minimum: 0
        property real maximum: 1
        property string label: ""
        signal moved(real v)
        width: 320; height: 34
        Text { width: 112; wrapMode: Text.WordWrap; text: sl.label; color: fe.ink; font.pixelSize: 13 * fe.textScale; anchors { left: parent.left; verticalCenter: parent.verticalCenter } }
        Rectangle {
            id: track; width: 150; height: 8; radius: 4; color: "#2a2620"; border.color: fe.edge
            anchors { right: pct.left; rightMargin: 10; verticalCenter: parent.verticalCenter }
            Rectangle { width: parent.width * Math.max(0, Math.min(1, (sl.value - sl.minimum) / (sl.maximum - sl.minimum))); height: parent.height; radius: 4; color: fe.gold }
            MouseArea {
                anchors.fill: parent; anchors.margins: -8
                onPressed: (m) => sl.moved(sl.minimum + (sl.maximum - sl.minimum) * Math.max(0, Math.min(1, (m.x - 8) / track.width)))
                onPositionChanged: (m) => { if (pressed) sl.moved(sl.minimum + (sl.maximum - sl.minimum) * Math.max(0, Math.min(1, (m.x - 8) / track.width))) }
            }
        }
        Text { id: pct; text: Math.round(sl.value * 100) + "%"; color: fe.faint; font.pixelSize: 12 * fe.textScale; width: 38; horizontalAlignment: Text.AlignRight; anchors { right: parent.right; verticalCenter: parent.verticalCenter } }
    }
    // Dropdown: closed looks like a MenuButton; opens a list of { code, name } options under it.
    component Dropdown: Item {
        id: dd
        property var options: []            // [ { code, name }, ... ]
        property string value: ""
        signal chosen(string code)
        width: 320; height: 42; z: open ? 20 : 0
        property bool open: false
        readonly property string currentLabel: {
            for (let i = 0; i < options.length; ++i)
                if (options[i].code === value) return options[i].name
            return options.length ? options[0].name : ""
        }
        Rectangle {
            id: face
            width: parent.width; height: 42; radius: 5
            color: faceMa.pressed ? "#7d5a2a" : (faceMa.containsMouse || dd.open ? "#5a4222" : "#2b2418")
            border.color: fe.edge; border.width: 1
            Text {
                anchors { left: parent.left; right: chevron.left; verticalCenter: parent.verticalCenter; leftMargin: 14; rightMargin: 8 }
                text: dd.currentLabel; color: fe.ink; font.pixelSize: 15 * fe.textScale; font.letterSpacing: 1
                elide: Text.ElideRight
            }
            Text {
                id: chevron
                anchors { right: parent.right; rightMargin: 14; verticalCenter: parent.verticalCenter }
                text: dd.open ? "▴" : "▾"; color: fe.gold; font.pixelSize: 14 * fe.textScale
            }
            MouseArea { id: faceMa; anchors.fill: parent; hoverEnabled: true; onClicked: dd.open = !dd.open }
        }
        Rectangle {
            visible: dd.open
            width: parent.width
            height: Math.min(optionsCol.implicitHeight + 8, 280)
            y: face.height + 4
            radius: 5; color: "#1f1c18"; border.color: fe.edge; border.width: 1
            clip: true
            Flickable {
                anchors.fill: parent; anchors.margins: 4
                contentHeight: optionsCol.height
                boundsBehavior: Flickable.StopAtBounds
                clip: true
                Column {
                    id: optionsCol
                    width: parent.width; spacing: 2
                    Repeater {
                        model: dd.options
                        Rectangle {
                            required property var modelData
                            width: optionsCol.width; height: 34; radius: 4
                            color: rowMa.containsMouse ? "#5a4222" : (modelData.code === dd.value ? "#4a3620" : "transparent")
                            border.color: modelData.code === dd.value ? fe.gold : "transparent"; border.width: 1
                            Text {
                                anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; leftMargin: 12; rightMargin: 12 }
                                text: parent.modelData.name; color: fe.ink; font.pixelSize: 14 * fe.textScale; elide: Text.ElideRight
                            }
                            MouseArea {
                                id: rowMa; anchors.fill: parent; hoverEnabled: true
                                onClicked: { dd.chosen(parent.modelData.code); dd.open = false }
                            }
                        }
                    }
                }
            }
        }
        // Click outside the face/list closes the menu. Lives behind the popup (z -1).
        MouseArea {
            visible: dd.open
            x: -4000; y: -4000; width: 8000; height: 8000; z: -1
            onClicked: dd.open = false
        }
    }
    component Toggle: Item {
        id: tg
        property bool checked: false
        property string label: ""
        signal toggled(bool v)
        width: 320; height: 30
        Text { text: tg.label; color: fe.ink; font.pixelSize: 13 * fe.textScale; anchors { left: parent.left; verticalCenter: parent.verticalCenter } }
        Rectangle {
            width: 44; height: 22; radius: 11; color: tg.checked ? "#4a3620" : "#2a2620"; border.color: tg.checked ? fe.gold : fe.edge
            anchors { right: parent.right; verticalCenter: parent.verticalCenter }
            Rectangle { width: 16; height: 16; radius: 8; color: tg.checked ? fe.gold : fe.dim; anchors.verticalCenter: parent.verticalCenter; x: tg.checked ? parent.width - width - 3 : 3 }
            MouseArea { anchors.fill: parent; onClicked: tg.toggled(!tg.checked) }
        }
    }
    component MedalDot: Rectangle {
        property string medal: ""
        width: 14; height: 14; radius: 7
        color: medal ? fe.medalColor(medal) : "transparent"; border.color: medal ? Qt.darker(fe.medalColor(medal), 1.4) : fe.dim
    }

    // ---- main menu -------------------------------------------------------------------------------
    Item {
        anchors.fill: parent; visible: fe.screen === "menu"
        Flickable {
            id: menuScroll
            anchors.fill: parent; clip: true; contentWidth: width; contentHeight: Math.max(height, menuContent.implicitHeight + 80)
        Column {
            id: menuContent
            x: (menuScroll.width - width) / 2; y: Math.max(30, (menuScroll.height - implicitHeight) / 2)
            spacing: 8; width: 320
            Heading { text: "IRONFANG"; font.pixelSize: 64 * fe.textScale; font.letterSpacing: 8 }
            Text { anchors.horizontalCenter: parent.horizontalCenter; text: Loc.tr("game.subtitle"); color: fe.ink; font.pixelSize: 22 * fe.textScale; font.letterSpacing: 6 }
            Small { anchors.horizontalCenter: parent.horizontalCenter; width: fe.width - 40; horizontalAlignment: Text.AlignHCenter; text: Loc.tr("game.tagline") }
            Item { width: 1; height: 16 }
            MenuButton {
                readonly property string next: (void fe.progressRev, fe.progress ? Campaign.nextMission(fe.progress) : "")
                visible: fe.progress && fe.progress.campaign.started && next !== ""
                label: Loc.tr("menu.continue"); primary: true
                note: next ? Loc.tr("menu.continue_note", { mission: fe.missionTitle(Campaign.info(next)) }) : ""
                onClicked: { fe.selectedMission = next; fe.screen = "briefing" }
            }
            MenuButton { visible: fe.checkpointAvailable; label: Loc.tr("checkpoint.resume"); note: fe.checkpointNote(); onClicked: fe.checkpointResumeRequested() }
            MenuButton { label: Loc.tr("menu.campaign"); primary: !(fe.progress && fe.progress.campaign.started); onClicked: fe.screen = "campaign" }
            MenuButton { label: Loc.tr("menu.skirmish"); note: Loc.tr("scenario.classic_siege.title"); onClicked: { fe.selectedMission = "classic_siege"; fe.screen = "briefing" } }
            MenuButton { label: Loc.tr("menu.showcase"); onClicked: fe.showcaseRequested() }
            MenuButton { label: Loc.tr("menu.settings"); onClicked: fe.screen = "settings" }
            MenuButton { label: Loc.tr("menu.credits"); onClicked: fe.screen = "credits" }
            MenuButton { visible: fe.desktop; label: Loc.tr("menu.exit"); onClicked: fe.exitRequested() }
        }
        }
        Footer {}
    }

    component UpgradeNode: Rectangle {
        id: node
        required property string upgrade
        readonly property string availability: tree.availability(upgrade)
        readonly property var theme: tree.themes[availability]
        readonly property bool highlighted: activeFocus || tree.selected === upgrade || nodeMouse.containsMouse
        width: (parent.width - 8) / 2
        height: Math.max(64, nodeText.implicitHeight + 14)
        radius: 5
        gradient: Gradient {
            GradientStop { position: 0; color: node.theme.top }
            GradientStop { position: 1; color: node.theme.bottom }
        }
        border.color: node.theme.edge
        border.width: availability === "owned" ? 2 : 1
        Rectangle {
            anchors.fill: parent; anchors.margins: 3
            visible: node.highlighted
            radius: 3; color: "transparent"; border.color: node.theme.text
            opacity: node.activeFocus || tree.selected === node.upgrade ? 0.9 : 0.45
        }
        activeFocusOnTab: true
        function select() { tree.selected = upgrade; forceActiveFocus() }
        onActiveFocusChanged: if (activeFocus) {
            const top = mapToItem(treeContents, 0, 0).y
            if (top < treeScroll.contentY) treeScroll.contentY = top
            else if (top + height > treeScroll.contentY + treeScroll.height)
                treeScroll.contentY = top + height - treeScroll.height
        }
        Keys.onSpacePressed: select()
        Keys.onReturnPressed: select()
        MouseArea { id: nodeMouse; anchors.fill: parent; hoverEnabled: true; onClicked: node.select() }
        Row {
            anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; margins: 6 }
            spacing: 5
            Image {
                source: fe.clanIcon(node.upgrade, node.availability === "locked"); width: 42; height: 42
                opacity: node.availability === "locked" ? 0.68 : node.availability === "missing" ? 0.86 : 1
                anchors.verticalCenter: parent.verticalCenter
            }
            Column {
                id: nodeText
                width: parent.width - 47
                anchors.verticalCenter: parent.verticalCenter
                Body {
                    width: parent.width; text: Loc.tr("clan." + node.upgrade)
                    color: node.theme.text; font.bold: node.availability === "owned"
                }
                Small { width: parent.width; text: tree.status(node.upgrade); color: node.theme.caption }
            }
        }
    }

    Item {
        id: tree
        anchors.fill: parent
        visible: fe.screen === "upgrades"
        property string selected: "deep_pockets"
        property bool confirm: false
        readonly property var owned: (void fe.progressRev, fe.progress ? Clan.build(fe.progress.campaign) : [])
        readonly property int xp: (void fe.progressRev, fe.progress ? Clan.available(fe.progress.campaign) : 0)
        readonly property var required: Clan.prerequisites(selected) || []
        readonly property bool canBuy: !owned.includes(selected) && Clan.unlocked(owned, selected) && xp >= Balance.clan.cost
        readonly property var themes: ({
            locked:     {top: "#2c2e31", bottom: "#1e2022", edge: "#606369", text: "#d1d3d6", caption: "#b2b5ba"},
            missing:    {top: "#302b27", bottom: "#24201d", edge: "#917454", text: "#e7d5bb", caption: "#dfba86"},
            affordable: {top: "#3a452d", bottom: "#222d21", edge: "#91ab62", text: "#f0f7db", caption: "#c6df9c"},
            owned:      {top: "#745220", bottom: "#432a14", edge: "#f8cc69", text: "#fff4d5", caption: "#ffdb84"}
        })
        function availability(id) {
            if (owned.includes(id)) return "owned"
            if (!Clan.unlocked(owned, id)) return "locked"
            return xp >= Balance.clan.cost ? "affordable" : "missing"
        }
        function status(id) {
            switch (availability(id)) {
            case "locked": return Loc.tr("clan.locked")
            case "owned": return Loc.tr("clan.owned")
            case "affordable": return Loc.tr("clan.affordable")
            default: return Loc.tr("clan.missing", {xp: Balance.clan.cost - xp})
            }
        }
        onVisibleChanged: if (!visible) confirm = false
        Column {
            id: treeHeader
            anchors { top: parent.top; horizontalCenter: parent.horizontalCenter; topMargin: 12 }
            spacing: 5
            Heading { text: Loc.tr("clan.title"); font.pixelSize: Math.min(34 * fe.textScale, tree.width / 10); font.letterSpacing: 2 }
            Body { anchors.horizontalCenter: parent.horizontalCenter; color: fe.gold; text: Loc.tr("clan.xp", {xp: tree.xp}) }
        }
        Flickable {
            id: treeScroll
            anchors { left: parent.left; right: parent.right; top: treeHeader.bottom; bottom: treeFooter.top; margins: 8 }
            contentWidth: width; contentHeight: treeContents.height + 10; clip: true
            boundsBehavior: Flickable.StopAtBounds
            Column {
                id: treeContents
                width: Math.min(parent.width - 12, 920); x: (treeScroll.width - width) / 2
                spacing: 12
                Grid {
                    id: branchGrid
                    width: parent.width
                    columns: width >= 690 ? 2 : 1
                    spacing: 14
                    Repeater {
                        model: Balance.clan.branches
                        delegate: Column {
                            id: branch
                            required property var modelData
                            required property int index
                            width: (branchGrid.width - (branchGrid.columns - 1) * branchGrid.spacing) / branchGrid.columns
                            spacing: 4
                            Heading { text: branch.index === 0 ? Loc.tr("clan.goblins") : Loc.tr("clan.warriors"); font.pixelSize: 21 * fe.textScale; font.letterSpacing: 1 }
                            UpgradeNode { upgrade: branch.modelData[0]; anchors.horizontalCenter: parent.horizontalCenter }
                            Item {
                                width: parent.width; height: 16
                                Rectangle { x: parent.width / 4; width: parent.width / 2; y: 7; height: 2; color: fe.edge }
                                Repeater {
                                    model: [0.25, 0.5, 0.75]
                                    Rectangle { x: parent.width * modelData; width: 2; height: 9; y: index === 1 ? 0 : 7; color: fe.edge }
                                }
                            }
                            Row {
                                width: parent.width; spacing: 8
                                UpgradeNode { upgrade: branch.modelData[1] }
                                UpgradeNode { upgrade: branch.modelData[2] }
                            }
                            Item {
                                width: parent.width; height: 16
                                Rectangle { x: parent.width / 4; width: parent.width / 2; y: 7; height: 2; color: fe.edge }
                                Repeater {
                                    model: [0.25, 0.5, 0.75]
                                    Rectangle { x: parent.width * modelData; width: 2; height: 9; y: index === 1 ? 7 : 0; color: fe.edge }
                                }
                            }
                            UpgradeNode { upgrade: branch.modelData[3]; anchors.horizontalCenter: parent.horizontalCenter }
                            Small { anchors.horizontalCenter: parent.horizontalCenter; text: Loc.tr("clan.either") }
                        }
                    }
                }
            }
        }
        Column {
            id: treeFooter
            anchors { bottom: parent.bottom; horizontalCenter: parent.horizontalCenter; bottomMargin: 8 }
            spacing: 5; width: Math.min(parent.width - 20, 650)
            Small { visible: tree.confirm; width: parent.width; horizontalAlignment: Text.AlignHCenter; text: Loc.tr("clan.reset_confirm") }
            Rectangle {
                visible: !tree.confirm
                width: parent.width; height: preview.implicitHeight + 20
                radius: 5; color: fe.panel; border.color: fe.edge
                Column {
                    id: preview
                    x: 10; y: 10; width: parent.width - 20; spacing: 4
                    Body { width: parent.width; text: Loc.tr("clan.selected", {name: Loc.tr("clan." + tree.selected), state: tree.status(tree.selected)}); color: fe.gold; font.bold: true }
                    Body { width: parent.width; text: fe.clanEffect(tree.selected) }
                    Small {
                        width: parent.width
                        text: tree.required.length ? Loc.tr("clan.requires", {names: tree.required.map(id => Loc.tr("clan." + id)).join(Loc.tr("clan.or"))}) : Loc.tr("clan.no_prerequisite")
                    }
                }
            }
            Row {
                width: parent.width; spacing: 6
                MenuButton { width: (parent.width - 12) / 3; label: tree.confirm ? Loc.tr("common.cancel") : Loc.tr("common.back"); onClicked: { if (tree.confirm) tree.confirm = false; else fe.screen = fe.upgradesReturn } }
                MenuButton {
                    width: (parent.width - 12) / 3
                    label: Loc.tr("clan.reset")
                    usable: tree.owned.length > 0
                    onClicked: {
                        if (!tree.confirm) tree.confirm = true
                        else if (fe.game.editClan("")) tree.confirm = false
                    }
                }
                MenuButton {
                    width: (parent.width - 12) / 3
                    label: Loc.tr("clan.buy", {xp: Balance.clan.cost})
                    primary: true; usable: tree.canBuy && !tree.confirm
                    onClicked: fe.game.editClan(tree.selected)
                }
            }
        }
    }

    // ---- campaign map (list form until the illustrated map exists - docs/asset-requests.md) -------
    Item {
        anchors.fill: parent; visible: fe.screen === "campaign"
        Flickable {
            id: campaignScroll
            anchors.fill: parent; clip: true; contentWidth: width; contentHeight: Math.max(height, campaignContent.implicitHeight + 80)
        Column {
            id: campaignContent
            x: (campaignScroll.width - width) / 2; y: 30
            spacing: 10; width: Math.min(campaignScroll.width - 40, 760)
            Heading { text: Loc.tr("campaign.title") }
            MenuButton { anchors.horizontalCenter: parent.horizontalCenter; label: Loc.tr("clan.title"); onClicked: fe.openUpgrades() }
            Small { anchors.horizontalCenter: parent.horizontalCenter; text: Loc.tr("campaign.subtitle") }
            Item { width: 1; height: 6 }
            Repeater {
                model: Campaign.missions()
                Rectangle {
                    id: card
                    required property var modelData
                    readonly property bool unlocked: (void fe.progressRev, fe.progress ? Campaign.isUnlocked(fe.progress, modelData.id) : modelData.number === 1)
                    readonly property bool completed: (void fe.progressRev, fe.progress ? Campaign.isCompleted(fe.progress, modelData.id) : false)
                    readonly property bool authored: !!modelData.definition
                    readonly property bool playable: unlocked && authored
                    readonly property string bestMedal: (void fe.progressRev, fe.progress ? Campaign.bestMedalAnyDifficulty(fe.progress, modelData.id) : "")
                    width: parent.width; height: 56; radius: 6
                    color: cma.containsMouse && playable ? "#3b2d19" : (playable ? "#2b2418" : "#1e1c1a")
                    border.color: completed ? fe.gold : playable ? fe.edge : "#3a3530"
                    Row {
                        anchors { fill: parent; margins: 10 }
                        spacing: 14
                        Rectangle {
                            width: 36; height: 36; radius: 18; anchors.verticalCenter: parent.verticalCenter
                            color: card.completed ? "#4a3620" : "#24211d"; border.color: card.playable ? fe.gold : "#4a4038"
                            Text { anchors.centerIn: parent; text: card.modelData.number; color: card.playable ? fe.gold : fe.dim; font.pixelSize: 16 * fe.textScale; font.bold: true }
                        }
                        Image {
                            visible: card.width >= 550
                            width: 80; height: 46; anchors.verticalCenter: parent.verticalCenter
                            readonly property string art: card.modelData.definition ? card.modelData.definition.briefing.illustration : ""
                            source: art ? (fe.game && fe.game.assetBase ? fe.game.assetBase + art : Qt.resolvedUrl(art)) : ""
                            fillMode: Image.PreserveAspectCrop; asynchronous: true
                        }
                        Column {
                            width: Math.max(140, card.width - (card.width >= 550 ? 280 : 170))
                            anchors.verticalCenter: parent.verticalCenter; spacing: 2
                            Text { width: parent.width; elide: Text.ElideRight; text: Loc.tr(card.modelData.titleKey); color: card.playable ? fe.ink : fe.dim; font.pixelSize: 16 * fe.textScale; font.bold: true }
                            Small { width: parent.width; maximumLineCount: 1; elide: Text.ElideRight; text: !card.unlocked ? Loc.tr("campaign.locked", { n: card.modelData.number - 1 })
                                          : !card.authored ? Loc.tr("campaign.in_development")
                                          : Loc.tr(card.modelData.taglineKey) }
                        }
                    }
                    Row {
                        anchors { right: parent.right; rightMargin: 14; verticalCenter: parent.verticalCenter }
                        spacing: 8
                        Small { visible: card.completed; text: fe.medalName(card.bestMedal); anchors.verticalCenter: parent.verticalCenter }
                        MedalDot { visible: card.completed; medal: card.bestMedal; anchors.verticalCenter: parent.verticalCenter }
                        Text { visible: !card.unlocked; text: "🔒"; color: fe.dim; font.pixelSize: 16 * fe.textScale }
                    }
                    MouseArea { id: cma; anchors.fill: parent; hoverEnabled: true; enabled: card.playable; onClicked: { fe.selectedMission = card.modelData.id; fe.screen = "briefing" } }
                }
            }
            Item { width: 1; height: 10 }
            Row {
                anchors.horizontalCenter: parent.horizontalCenter; spacing: 10
                MenuButton { width: 200; label: Loc.tr("common.back"); onClicked: fe.screen = "menu" }
                MenuButton { width: 200; visible: fe.progress && fe.progress.campaign.started; label: Loc.tr("campaign.reset"); onClicked: confirmReset.visible = true }
            }
        }
        }
        Rectangle {
            id: confirmReset
            visible: false; anchors.centerIn: parent; width: 420; height: 160; radius: 8; color: fe.panel; border.color: fe.red
            Column {
                anchors.centerIn: parent; spacing: 12
                Body { width: 380; horizontalAlignment: Text.AlignHCenter; text: Loc.tr("campaign.reset_confirm") }
                Row {
                    anchors.horizontalCenter: parent.horizontalCenter; spacing: 10
                    MenuButton { width: 160; label: Loc.tr("campaign.reset_yes"); onClicked: { confirmReset.visible = false; fe.resetProgressRequested() } }
                    MenuButton { width: 160; label: Loc.tr("common.cancel"); primary: true; onClicked: confirmReset.visible = false }
                }
            }
        }
    }

    readonly property bool checkpointAvailable: (void progressRev, game ? game.hasCheckpoint() : false)
    function checkpointNote() {
        void progressRev
        const saved = progress && progress.checkpoint
        return saved ? Loc.tr("checkpoint.note", {mission: missionTitle(Campaign.info(saved.missionId)), time: Loc.fmtTime(saved.time)}) : ""
    }

    // ---- briefing -------------------------------------------------------------------------------
    Item {
        id: briefingPage
        anchors.fill: parent; visible: fe.screen === "briefing"
        readonly property var m: fe.briefingMission
        readonly property var info: fe.briefingInfo
        Flickable {
            id: briefingScroll
            anchors.fill: parent; clip: true; contentWidth: width; contentHeight: Math.max(height, briefRow.implicitHeight + 80)
        Grid {
            id: briefRow
            columns: fe.width >= 900 ? 2 : 1
            x: (briefingScroll.width - width) / 2; y: 30
            spacing: 28
            // illustration (mission art) or a labelled dummy panel until it exists (docs/asset-requests.md)
            Rectangle {
                width: briefRow.columns === 2 ? 340 : Math.min(fe.width - 40, 440); height: width * 9 / 16; radius: 8; color: "#24211d"; border.color: fe.edge; clip: true
                readonly property string art: fe.briefingMission && fe.briefingMission.briefing.illustration ? fe.briefingMission.briefing.illustration : ""
                Image {
                    anchors.fill: parent; anchors.margins: 1
                    visible: parent.art !== ""
                    source: parent.art === "" ? "" : (fe.game && fe.game.assetBase ? fe.game.assetBase + parent.art : Qt.resolvedUrl(parent.art))
                    fillMode: Image.PreserveAspectCrop; asynchronous: true; smooth: true
                }
                Column {
                    visible: parent.art === ""
                    anchors.centerIn: parent; spacing: 6
                    Text { anchors.horizontalCenter: parent.horizontalCenter; text: briefingPage.info && briefingPage.info.number ? briefingPage.info.number : "⚔"; color: fe.gold; font.pixelSize: 56 * fe.textScale; font.bold: true }
                    Small { anchors.horizontalCenter: parent.horizontalCenter; text: Loc.tr("briefing.illustration_placeholder") }
                }
            }
            Column {
                id: briefDetails
                width: Math.min(fe.width - 40, 440); spacing: 10
                Text { width: parent.width; wrapMode: Text.WordWrap; text: briefingPage.info ? Loc.tr(briefingPage.info.titleKey) : ""; color: fe.gold; font.pixelSize: 30 * fe.textScale; font.bold: true; font.letterSpacing: 2 }
                Body {
                    width: parent.width
                    text: { const m = briefingPage.m; return m ? (m.briefing.intro ? Loc.trOr(m.briefing.intro) : Loc.trOr(m.description)) : Loc.tr("briefing.unavailable") }
                }
                Text { text: Loc.tr("briefing.objectives"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 6 }
                Repeater {
                    model: briefingPage.m ? briefingPage.m.objectives.filter(o => !o.hidden) : []
                    Small { required property var modelData; width: briefDetails.width; text: (modelData.optional ? "◇ " + Loc.tr("objective.optional_prefix") + " " : "◆ ") + Loc.trOr(modelData.text, modelData.textArgs); color: modelData.optional ? fe.faint : fe.ink }
                }
                Text { text: Loc.tr("briefing.medals"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 6 }
                Column {
                    readonly property var crit: briefingPage.m ? Campaign.criteria(briefingPage.m, fe.selectedDifficulty) : { steel: [], gold: [] }
                    spacing: 2
                    Row { spacing: 8; MedalDot { medal: "iron"; anchors.verticalCenter: parent.verticalCenter } Small { width: briefDetails.width - 26; text: Loc.tr("medal.iron") + " — " + Loc.tr("medal.criteria.complete") } }
                    Row { spacing: 8; MedalDot { medal: "steel"; anchors.verticalCenter: parent.verticalCenter }
                          Small { width: briefDetails.width - 26; text: Loc.tr("medal.steel") + " — " + (parent.parent.crit.steel.length ? parent.parent.crit.steel.map(c => Loc.tr(c.key, c.args)).join(", ") : Loc.tr("medal.criteria.none")) } }
                    Row { spacing: 8; MedalDot { medal: "gold"; anchors.verticalCenter: parent.verticalCenter }
                          Small { width: briefDetails.width - 26; text: Loc.tr("medal.gold") + " — " + (parent.parent.crit.gold.length ? parent.parent.crit.gold.map(c => Loc.tr(c.key, c.args)).join(", ") : Loc.tr("medal.criteria.none")) } }
                }
                Text { text: Loc.tr("briefing.difficulty"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 6 }
                Row {
                    width: parent.width; spacing: 8
                    Repeater {
                        model: Balance.difficultyOrder
                        Rectangle {
                            required property string modelData
                            width: (parent.width - 16) / 3; height: 64; radius: 5
                            color: fe.selectedDifficulty === modelData ? "#4a3620" : "#2b2418"
                            border.color: fe.selectedDifficulty === modelData ? fe.gold : fe.edge
                            Column {
                                anchors.centerIn: parent; width: parent.width - 10; spacing: 1
                                Text { anchors.horizontalCenter: parent.horizontalCenter; text: fe.difficultyName(parent.parent.modelData); color: fe.ink; font.pixelSize: 14 * fe.textScale }
                                Small { anchors.horizontalCenter: parent.horizontalCenter; text: Loc.tr("difficulty." + parent.parent.modelData + ".note"); font.pixelSize: 10 * fe.textScale; width: 146; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap; lineHeight: 1.05 }
                            }
                            MouseArea { anchors.fill: parent; onClicked: fe.selectedDifficulty = parent.modelData }
                        }
                    }
                }
                Small {
                    readonly property var best: (void fe.progressRev, fe.progress ? Campaign.bestFor(fe.progress, fe.selectedMission, fe.selectedDifficulty) : null)
                    visible: best !== null
                    text: best ? Loc.tr("briefing.best", { medal: fe.medalName(best.medal), time: Loc.fmtTime(best.time) }) : ""
                }
                Row {
                    spacing: 10
                    MenuButton { width: (briefDetails.width - 10) / 2; primary: true; usable: briefingPage.m !== null; label: Loc.tr("briefing.start"); onClicked: fe.startMissionRequested(fe.selectedMission, fe.selectedDifficulty) }
                    MenuButton { width: (briefDetails.width - 10) / 2; label: Loc.tr("common.back"); onClicked: fe.screen = Campaign.isCampaignMission(fe.selectedMission) ? "campaign" : "menu" }
                }
            }
        }
        }
    }

    // ---- results ---------------------------------------------------------------------------------
    Flickable {
        id: resultsScroll
        anchors.fill: parent; visible: fe.screen === "results"
        contentWidth: width; contentHeight: Math.max(height, resultCard.height + 24); clip: true
        boundsBehavior: Flickable.StopAtBounds
        Rectangle {
            id: resultCard
            x: (resultsScroll.width - width) / 2; y: (resultsScroll.contentHeight - height) / 2
            width: Math.min(560, resultsScroll.width - 24); height: col.implicitHeight + 40
            radius: 8; color: fe.panel; border.color: col.r && col.r.victory ? fe.gold : fe.red
            Column {
                id: col
                anchors { top: parent.top; topMargin: 20; horizontalCenter: parent.horizontalCenter }
                spacing: 8; width: Math.min(500, parent.width - 24)
                readonly property var r: fe.lastResult
                Heading { text: col.r ? (col.r.victory ? Loc.tr("results.victory") : Loc.tr("results.defeat")) : ""; color: col.r && col.r.victory ? fe.gold : fe.red }
                Small { anchors.horizontalCenter: parent.horizontalCenter; text: col.r ? col.r.missionTitle + "  ·  " + fe.difficultyName(col.r.difficulty) : "" }
                Body { anchors.horizontalCenter: parent.horizontalCenter; horizontalAlignment: Text.AlignHCenter; width: parent.width; text: col.r ? Loc.trOr(col.r.outcomeText) : "" }
                Row {
                    visible: col.r && col.r.victory
                    anchors.horizontalCenter: parent.horizontalCenter; spacing: 10
                    MedalDot { medal: col.r ? col.r.medal : ""; width: 22; height: 22; radius: 11; anchors.verticalCenter: parent.verticalCenter }
                    Text { text: col.r ? Loc.tr("results.medal", { medal: fe.medalName(col.r.medal) }) : ""; color: col.r ? fe.medalColor(col.r.medal) : fe.ink; font.pixelSize: 18 * fe.textScale; font.bold: true }
                }
                Item { width: 1; height: 4 }
                Grid {
                    id: statsGrid
                    columns: col.width >= 395 ? 2 : 1
                    columnSpacing: 16; rowSpacing: 4; anchors.horizontalCenter: parent.horizontalCenter
                    readonly property real cellWidth: (col.width - (columns - 1) * columnSpacing) / columns
                    component Stat: Row { property string k: ""; property string v: ""; spacing: 8; width: statsGrid.cellWidth
                        Small { text: k; width: parent.width * 0.62 } Text { text: v; color: fe.ink; font.pixelSize: 12 * fe.textScale; font.bold: true } }
                    Stat { k: Loc.tr("results.time"); v: col.r ? Loc.fmtTime(col.r.time) : "" }
                    Stat { k: Loc.tr("results.iron_gathered"); v: col.r ? String(col.r.ironGathered) : "" }
                    Stat { k: Loc.tr("results.units_produced"); v: col.r ? String(col.r.unitsProduced) : "" }
                    Stat { k: Loc.tr("results.units_lost"); v: col.r ? String(col.r.unitsLost) : "" }
                    Stat { k: Loc.tr("results.enemies_defeated"); v: col.r ? String(col.r.unitsKilled) : "" }
                    Stat { k: Loc.tr("results.buildings_destroyed"); v: col.r ? String(col.r.buildingsDestroyed) : "" }
                    Stat { k: Loc.tr("results.optional"); v: col.r ? col.r.optionalComplete + " / " + col.r.optionalTotal : "" }
                    Stat { k: Loc.tr("results.previous_best"); v: col.r && col.r.previousBest ? fe.medalName(col.r.previousBest.medal) + " · " + Loc.fmtTime(col.r.previousBest.time) : Loc.tr("results.none") }
                }
                Small { visible: col.r && col.r.newlyUnlocked.length > 0; anchors.horizontalCenter: parent.horizontalCenter; color: fe.gold
                        text: col.r ? Loc.tr("results.unlocked", { mission: col.r.newlyUnlocked.map(id => fe.missionTitle(Campaign.info(id))).join(", ") }) : "" }
                Item { width: 1; height: 4 }
                Small {
                    anchors.horizontalCenter: parent.horizontalCenter; color: fe.gold
                    visible: col.r && col.r.victory && col.r.campaign
                    text: col.r && col.r.firstClear ? Loc.tr("clan.first_clear", {xp: Balance.clan.reward}) : Loc.tr("clan.already_earned")
                }
                MenuButton { anchors.horizontalCenter: parent.horizontalCenter; visible: col.r && col.r.campaign; width: Math.min(320, col.width); label: Loc.tr("clan.title"); onClicked: fe.openUpgrades() }
                Row {
                    id: resultActions
                    anchors.horizontalCenter: parent.horizontalCenter; spacing: 8
                    readonly property real buttonWidth: Math.min(160, (col.width - spacing * (nextAction.visible ? 2 : 1)) / (nextAction.visible ? 3 : 2))
                    MenuButton {
                        id: nextAction
                        readonly property string next: (void fe.progressRev, fe.progress && col.r && col.r.victory && col.r.campaign ? Campaign.nextMission(fe.progress) : "")
                        visible: next !== ""; width: resultActions.buttonWidth; primary: true; label: Loc.tr("results.next_mission")
                        onClicked: { fe.selectedMission = next; fe.screen = "briefing" }
                    }
                    MenuButton { width: resultActions.buttonWidth; primary: !(col.r && col.r.victory); label: Loc.tr("results.replay"); onClicked: fe.restartRequested() }
                    MenuButton { width: resultActions.buttonWidth; label: col.r && col.r.campaign ? Loc.tr("results.campaign_map") : Loc.tr("results.main_menu")
                                 onClicked: fe.quitToMenuRequested() }
                }
            }
        }
    }

    Epilogue {
        anchors.fill: parent
        visible: fe.screen === "epilogue"
        textScale: fe.textScale
        assetBase: fe.game ? fe.game.assetBase : ""
        onContinueRequested: fe.screen = "results"
        Column {
            anchors { top: parent.top; left: parent.left; margins: 10 }
            spacing: 4
            Small { color: fe.gold; text: fe.lastResult && fe.lastResult.firstClear ? Loc.tr("clan.first_clear", {xp: Balance.clan.reward}) : Loc.tr("clan.already_earned") }
            MenuButton { width: 210; label: Loc.tr("clan.title"); onClicked: fe.openUpgrades() }
        }
    }

    // ---- settings (persisted independently from progress) ------------------------------------------
    Item {
        id: settingsScreen
        anchors.fill: parent; visible: fe.screen === "settings"
        // Auto follows the launcher (QTMESH_LANG), then the system language. "Auto" stays
        // untranslated, same as Scrapfall; the name beside it is that language's own name.
        readonly property var languageOptions: {
            const opts = [{ code: "", name: "Auto · " + Loc.languageName(Loc.autoCode()) }]
            for (let i = 0; i < Loc.languages.length; ++i) opts.push(Loc.languages[i])
            return opts
        }
        Flickable {
            id: settingsScroll
            anchors.fill: parent; clip: true; contentWidth: width; contentHeight: Math.max(height, settingsContent.implicitHeight + 80)
        Column {
            id: settingsContent
            x: (settingsScroll.width - width) / 2; y: 30
            spacing: 10; width: 320
            Heading { text: Loc.tr("settings.title") }
            Item { width: 1; height: 8 }
            Text { text: Loc.tr("settings.language"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true }
            Dropdown {
                options: settingsScreen.languageOptions
                value: fe.settings ? fe.settings.language : ""
                onChosen: (code) => { fe.settings.language = code; fe.settingsEdited() }
            }
            Text { text: Loc.tr("settings.audio"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 8 }
            Slider { label: Loc.tr("settings.master"); value: fe.settings ? fe.settings.audio.master : 1; onMoved: (v) => { fe.settings.audio.master = v; fe.settingsEdited() } }
            Slider { label: Loc.tr("settings.music"); value: fe.settings ? fe.settings.audio.music : 0.35; onMoved: (v) => { fe.settings.audio.music = v; fe.settingsEdited() } }
            Slider { label: Loc.tr("settings.effects"); value: fe.settings ? fe.settings.audio.effects : 0.8; onMoved: (v) => { fe.settings.audio.effects = v; fe.settingsEdited() } }
            Text { text: Loc.tr("settings.controls"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 8 }
            Slider { label: Loc.tr("settings.camera_speed"); minimum: 0.5; maximum: 1.5; value: fe.game ? fe.game.cameraSpeed : 1; onMoved: (v) => { fe.settings.controls.cameraSpeed = v; fe.settingsEdited() } }
            Slider { label: Loc.tr("settings.zoom_speed"); minimum: 0.5; maximum: 1.5; value: fe.game ? fe.game.zoomSensitivity : 1; onMoved: (v) => { fe.settings.controls.zoomSensitivity = v; fe.settingsEdited() } }
            Repeater {
                model: Controls.actions
                MenuButton {
                    required property string modelData
                    label: Loc.tr("controls." + modelData) + "  ·  " + Controls.keyLabel(fe.game ? fe.game.keyBindings[modelData] : Controls.defaults[modelData])
                    note: fe.remappingAction === modelData ? Loc.tr("controls.capture") : ""
                    onClicked: { fe.remappingAction = modelData; fe.forceActiveFocus() }
                }
            }
            MenuButton { label: Loc.tr("controls.reset"); onClicked: { fe.settings.controls.keyBindings = Controls.defaultBindings(); fe.settingsEdited() } }
            Text { text: Loc.tr("settings.accessibility"); color: fe.gold; font.pixelSize: 13 * fe.textScale; font.bold: true; topPadding: 8 }
            Slider { label: Loc.tr("settings.text_size"); minimum: 1; maximum: 1.25; value: fe.game ? fe.game.uiTextScale : 1; onMoved: (v) => { fe.settings.accessibility.uiScale = v; fe.settingsEdited() } }
            Toggle { label: Loc.tr("settings.high_contrast"); checked: fe.settings ? fe.settings.accessibility.highContrastSelection : false; onToggled: (v) => { fe.settings.accessibility.highContrastSelection = v; fe.settingsEdited() } }
            Item { width: 1; height: 8 }
            MenuButton { label: Loc.tr("common.back"); primary: true; onClicked: fe.screen = fe.game && fe.game.phase === "paused" ? "paused" : "menu" }
        }
        }
    }

    // ---- credits ----------------------------------------------------------------------------------
    Item {
        anchors.fill: parent; visible: fe.screen === "credits"
        Column {
            anchors.centerIn: parent; spacing: 14
            Heading { text: Loc.tr("menu.credits") }
            Text {
                width: Math.min(fe.width - 60, 720); wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter
                color: fe.ink; font.pixelSize: 14 * fe.textScale; lineHeight: 1.3
                text: Loc.tr("credits.body")
            }
            MenuButton { anchors.horizontalCenter: parent.horizontalCenter; label: Loc.tr("common.back"); primary: true; onClicked: fe.screen = "menu" }
        }
    }

    // ---- pause -----------------------------------------------------------------------------------
    Item {
        anchors.fill: parent; visible: fe.screen === "paused"
        Column {
            anchors.centerIn: parent; spacing: 8; width: 320
            Heading { text: Loc.tr("pause.title"); font.pixelSize: 48 * fe.textScale }
            Item { width: 1; height: 10 }
            MenuButton { label: Loc.tr("pause.resume"); primary: true; onClicked: fe.resumeRequested() }
            MenuButton { visible: fe.checkpointAvailable && fe.progress.checkpoint.missionId === fe.game.currentMissionId; label: Loc.tr("checkpoint.resume"); note: fe.checkpointNote(); onClicked: fe.checkpointResumeRequested() }
            MenuButton { label: Loc.tr("pause.restart"); onClicked: fe.restartRequested() }
            MenuButton { label: Loc.tr("menu.settings"); onClicked: fe.screen = "settings" }
            MenuButton { label: Loc.tr("pause.quit"); onClicked: fe.quitToMenuRequested() }
        }
    }
}
