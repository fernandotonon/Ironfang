// Ironfang: The Broken Crown - game root (an Item, so it runs both inside the desktop Window
// and when loaded by the Clayground Web Runtime from static files).
// Composition: GameWorld (3D scene) + entities (UnitView/BuildingView/Projectile, created
// imperatively) + JS rule modules (Economy, Production, Combat, Gather, EnemyAI, NavGrid,
// Steering) + Hud + Frontend (menus, briefing, results). A fixed 30 Hz simulation step drives all rules; rendering is
// frame-driven.
import QtQuick
import QtQuick3D
import Clayground.Canvas3D
import Clayground.Algorithm
import "scripts/NavGrid.js" as Nav
import "scripts/Steering.js" as Steer
import "scripts/Economy.js" as Economy
import "scripts/Production.js" as Production
import "scripts/Combat.js" as Combat
import "scripts/Tactics.js" as Tactics
import "scripts/Environment.js" as Environment
import "scripts/Abilities.js" as Abilities
import "scripts/CampaignSmoke.js" as CampaignSmoke
import "scripts/Checkpoint.js" as Checkpoint
import "scripts/Clan.js" as Clan
import "scripts/Controls.js" as Controls
import "scripts/Gather.js" as Gather
import "scripts/EnemyAI.js" as EnemyAI
import "scripts/Touch.js" as Touch
import "config/assets.js" as Assets
import "config/balance.js" as Balance
import "scripts/Mission.js" as Mission
import "scripts/Objectives.js" as Objectives
import "scripts/Triggers.js" as Triggers
import "scripts/Tutorial.js" as Tutorial
import "missions/classic_siege.js" as ClassicSiege
import "scripts/Save.js" as Save
import "scripts/Campaign.js" as Campaign

Item {
    id: game
    focus: true

    // ---- configuration ---------------------------------------------------------------------
    property real mapSize: 64                   // set from mission.map.size in startMatch
    readonly property real navCell: 1.0
    readonly property real simStep: Balance.match.simStep
    property int simSpeed: 1                    // debug: steps per step (keys [ ])
    property bool useModels: Qt.application.arguments.indexOf("--no-models") < 0
    // Model files: qrc:/ (relative) on desktop; on WebAssembly they are preloaded into the
    // in-memory filesystem under /game/ (own build: Qt loader `preload`; Clayground Web Runtime:
    // its app shell + assets-manifest.json).
    property string assetBase: Qt.platform.os === "wasm" ? "file:///game/" : ""
    property real cameraSpeed: 1
    property real zoomSensitivity: 1
    property real uiTextScale: 1
    property bool highContrastSelection: false
    property var keyBindings: Controls.defaultBindings()
    property string difficulty: Balance.defaultDifficulty

    // ---- mission ---------------------------------------------------------------------------
    // The match is built from a declarative mission definition (docs/mission-format.md).
    // Objectives and triggers drive victory/defeat and the HUD; the controller only feeds events.
    property var missionDef: ClassicSiege.mission     // definition to load (title screen default)
    property string currentMissionId: "classic_siege" // campaign/scenario id of the running match
    property var mission: null                        // Mission.load() result of the running match
    property var objectives: null                     // Objectives.create() state
    property var triggers: null                       // Triggers.create() state
    property string objectiveText: ""                 // HUD: active primary objective line
    property var objectiveRows: []                    // HUD: visible objectives (plain rows)
    property int _objRev: -1
    property var tutorial: null                       // Tutorial.create() state (missions with steps)
    property string tutorialText: ""
    property string tutorialHighlight: ""             // "hud:<panel>" | "world:<tag>" | ""
    property int tutorialIndex: 0
    property int tutorialTotal: 0
    readonly property var tutorialTarget: tutorialHighlight.indexOf("world:") === 0 ? (void tick, entityByTag(tutorialHighlight.slice(6))) : null
    property var producedCounts: ({})                 // "team/type" -> produced this mission
    property bool _cameraMoved: false
    property var _camStart: null
    property int _wavesCompleted: 0

    // ---- match state -----------------------------------------------------------------------
    property string phase: "title"              // title | playing | paused | victory | defeat | showcase | credits
    property real matchTime: 0
    property int tick: 0                        // bumps every sim step; HUD bindings depend on it
    property var economy: Economy.create(0)
    property real iron: 0
    property var enemyAI: null
    property var units: []
    property var buildings: []
    property var projectiles: []
    property var selection: []
    property var hoveredEntity: null
    property var playerFortress: null
    property var playerFoundry: null
    property var enemyFortress: null
    property int nextEntityId: 1
    property string notice: ""
    property string pendingCheckpoint: ""
    property string message: ""
    property real fps: 0
    property int unitsLost: 0
    property int unitsKilled: 0
    property int unitsProduced: 0
    property int buildingsLost: 0
    property int buildingsDestroyed: 0

    // ---- persistence (docs/save-format.md) ----------------------------------------------------
    property var progress: Save.emptyProgress()
    property var settings: Save.emptySettings()
    property var lastResult: null
    Storage { id: storage }
    function loadSaves() {
        const p = Save.parse(storage.read("progress"), "progress")
        if (!p.ok) console.warn("progress save unreadable (" + p.error + "), starting fresh")
        progress = p.data
        console.log("save: progress " + (p.empty ? "empty (new player)" : "loaded, last mission " + p.data.campaign.lastMission) + (storage.usingAdapter ? " via shell adapter" : ""))
        const st = Save.parse(storage.read("settings"), "settings")
        if (!st.ok) console.warn("settings unreadable (" + st.error + "), using defaults")
        settings = st.data
        if (p.migrated) saveProgress()
        if (st.migrated) saveSettings()
        frontend.progressRev++
    }
    function saveProgress() {
        const ok = storage.write("progress", Save.serialize(progress))
        if (!ok) { console.warn("saving progress failed:", storage.lastError); notice = Loc.tr("save.failed") }
        frontend.progressRev++
        return ok
    }
    function saveSettings() {
        const ok = storage.write("settings", Save.serialize(settings))
        if (!ok) { console.warn("saving settings failed:", storage.lastError); notice = Loc.tr("save.failed") }
        return ok
    }
    function applySettings() {
        Loc.setLanguage(Loc.resolve(settings.language || ""))
        cameraSpeed = Math.max(0.5, Math.min(1.5, Number(settings.controls.cameraSpeed) || 1))
        zoomSensitivity = Math.max(0.5, Math.min(1.5, Number(settings.controls.zoomSensitivity) || 1))
        uiTextScale = Math.max(1, Math.min(1.25, Number(settings.accessibility.uiScale) || 1))
        highContrastSelection = settings.accessibility.highContrastSelection === true
        keyBindings = Controls.normalize(settings.controls.keyBindings)
        world.rig.keyAway = 0; world.rig.keyRight = 0
        const a = settings.audio
        audio.sfxVolume = a.master * a.effects
        audio.musicVolume = a.master * a.music
        const args = Qt.application.arguments
        // scripted runs are silent unless --sound asks for it (browser audio verification)
        audio.soundOn = a.master > 0 && args.indexOf("--mute") < 0 && (args.indexOf("--sound") >= 0 || (!autotest && !autotestM1 && smokeMission === ""))
        if (objectives) refreshObjectives()
        refreshTutorial()
        if (phase === "playing" && audio.soundOn && !audio.musicPlaying) audio.startMusic()
    }
    function resetProgress() { Campaign.resetProgress(progress); saveProgress() }

    // ---- startup ---------------------------------------------------------------------------
    Component.onCompleted: {
        loadSaves()
        if (Qt.application.arguments.indexOf("--large-ui") >= 0) settings.accessibility.uiScale = 1.25
        applySettings()
        if (Qt.application.arguments.indexOf("--checkpoint-load") >= 0) {
            if (!restoreCheckpoint()) { console.error("CHECKPOINT-LOAD FAILED"); Qt.exit(1) }
        }
        else if (Qt.application.arguments.indexOf("--checkpoint-save") >= 0) startMission("m6_traitors_gate", "warrior")
        else if (Qt.application.arguments.indexOf("--autotest-m3") >= 0) startMission("m3_hold", "warrior")
        else if (Qt.application.arguments.indexOf("--autotest-tactics") >= 0) startMission("m2_stolen_mine", "warrior")
        else if (Qt.application.arguments.indexOf("--steam-capture") >= 0) startMission("m5_hammerfall", "warrior")
        else if (Qt.application.arguments.indexOf("--benchmark40") >= 0) startMission("m7_broken_crown", "warrior")
        else if (Qt.application.arguments.indexOf("--autotest-campaign") >= 0) {
            for (const id of ["m1_embers", "m2_stolen_mine", "m3_hold"]) progress.campaign.completed[id] = true
            startMission("m4_ashlands", "warrior")
        }
        else if (autotest) startMission("classic_siege", Balance.defaultDifficulty)
        else if (autotestM1) { Campaign.resetProgress(progress); startMission("m1_embers", Balance.defaultDifficulty) }
        else if (smokeMission !== "") startMission(smokeMission, Balance.defaultDifficulty)
        else if (Qt.application.arguments.indexOf("--showcase") >= 0 || Qt.application.arguments.indexOf("--capture-icons") >= 0) {
            phase = "showcase"
            const a = Qt.application.arguments, i = a.indexOf("--showcase")
            if (a[i + 1] && a[i + 1].indexOf("--") !== 0) { const k = showcase.entries.findIndex(e => e.id === a[i + 1]); if (k >= 0) showcase.index = k }
        }
    }
    // --ui-shots <lang>: walk every frontend screen in that language, screenshot each (ui-<lang>-<screen>.png), quit.
    readonly property string uiShotsLang: { const a = Qt.application.arguments; const i = a.indexOf("--ui-shots"); return i >= 0 && a[i + 1] ? a[i + 1] : "" }
    Timer {
        running: game.uiShotsLang !== ""
        interval: 700; repeat: true
        property int step: 0
        readonly property var screens: ["menu", "campaign", "briefing", "settings", "credits", "paused", "results", "upgrades"]
        onTriggered: {
            const idx = Math.floor(step / 2), shoot = step % 2 === 1
            if (idx >= screens.length) { Qt.quit(); return }
            const sc = screens[idx]
            if (!shoot) {
                Loc.setLanguage(game.uiShotsLang)
                if (sc === "paused") { if (phase !== "playing" && phase !== "paused") startMission("classic_siege", "warrior"); phase = "paused" }
                else if (sc === "results") {
                    lastResult = { missionId: "m1_embers", missionTitle: Loc.tr("mission.m1.title"), campaign: true, victory: true, firstClear: true, time: 612, difficulty: "warchief",
                                   unitsProduced: 7, unitsLost: 3, unitsKilled: 12, buildingsDestroyed: 1, buildingsLost: 0, ironGathered: 840,
                                   optionalComplete: 1, optionalTotal: 1, outcomeText: "m1.victory", medal: "gold",
                                   previousBest: { medal: "steel", time: 700 }, newlyUnlocked: ["m2_stolen_mine"], survivalUnlocked: false }
                    phase = "victory"
                } else {
                    if (phase !== "title") { clearWorld(); phase = "title" }
                    if (sc === "briefing") frontend.selectedMission = "m1_embers"
                    if (sc === "upgrades") {
                        progress.campaign.completed.m1_embers = true
                        progress.campaign.completed.m2_stolen_mine = true
                        progress.campaign.upgrades = ["deep_pockets"]
                        frontend.progressRev++
                    }
                    frontend.screen = sc
                }
            } else screenshot("ui-" + game.uiShotsLang + "-" + sc)
            step++
        }
    }
    // --smoke <missionId>: load a mission, run 8 s at 4x, log its state, screenshot, quit (desktop).
    readonly property string smokeMission: { const a = Qt.application.arguments; const i = a.indexOf("--smoke"); return i >= 0 && a[i + 1] ? a[i + 1] : "" }
    readonly property string smokeCam: { const a = Qt.application.arguments; const i = a.indexOf("--cam"); return i >= 0 && a[i + 1] ? a[i + 1] : "" }
    Timer {   // --cam x,z (with --smoke): look at that spot before the screenshot
        running: game.smokeMission !== "" && game.smokeCam !== "" && game.phase === "playing"
        interval: 1500; repeat: false
        onTriggered: { const p = smokeCam.split(","); world.rig.applyState({ px: Number(p[0]), py: 0, pz: Number(p[1]),
                       yaw: p[2] !== undefined ? Number(p[2]) : 0, pitch: p[3] !== undefined ? Number(p[3]) : 52, distance: p[4] !== undefined ? Number(p[4]) : 30 }) }
    }
    Timer {
        running: game.smokeMission !== "" && game.phase === "playing"
        interval: 8000; repeat: false
        onTriggered: {
            console.log("SMOKE " + mission.id + " phase=" + phase + " units=" + units.filter(u => u.alive).length + " buildings=" + buildings.length
                        + " iron=" + Math.floor(iron) + " objectives=" + JSON.stringify(objectiveRows.map(o => o.id + ":" + o.state))
                        + " tutorial=" + (tutorial ? (Tutorial.current(tutorial) ? Tutorial.current(tutorial).id : "done") : "none")
                        + " enemyAI=" + (enemyAI ? enemyAI.state : "none") + " fps=" + fps.toFixed(0)
                        + " camera=" + world.rig.pivot.x.toFixed(1) + "," + world.rig.pivot.z.toFixed(1) + "/" + world.rig.distance.toFixed(1) + " start=" + JSON.stringify(_camStart))
            screenshot("smoke-" + mission.id)
            if (Qt.platform.os !== "wasm") Qt.callLater(function() { quitTimer.start() })
        }
    }

    // ---- campaign flow -------------------------------------------------------------------------
    function startMission(id, diff) {
        const info = Campaign.info(id)
        if (!info || !info.definition) { console.warn("mission not available:", id); return }
        currentMissionId = id
        startMatch(diff, info.definition)
        if (Campaign.isCampaignMission(id)) {
            progress.campaign.started = true; progress.campaign.lastMission = id; progress.campaign.lastDifficulty = difficulty
            saveProgress()
        }
    }
    function hasCheckpoint() {
        const saved = progress.checkpoint
        const info = saved ? Campaign.info(saved.missionId) : null
        return !!info && !!info.definition && Checkpoint.validate(saved, info.definition)
    }
    function saveCheckpoint(id) {
        const saved = Checkpoint.capture(game, id, world.rig.state(), dialogue.state)
        if (!Checkpoint.validate(saved, missionDef)) { console.warn("checkpoint validation failed"); notice = Loc.tr("checkpoint.unavailable"); return false }
        progress.checkpoint = saved
        const ok = saveProgress()
        if (ok) flash(Loc.tr("checkpoint.saved"))
        gameEvent("checkpointReached", {id: id})
        return ok
    }
    function restoreCheckpoint() {
        if (!hasCheckpoint()) { notice = Loc.tr("checkpoint.unavailable"); return false }
        const saved = Checkpoint.clone(progress.checkpoint)
        startMission(saved.missionId, saved.difficulty)
        clearWorld()
        if (Campaign.isCampaignMission(currentMissionId)) {
            clanBuild = saved.clan ? saved.clan.build : []
            clanDeliveries = saved.clan ? saved.clan.deliveries : 0
            clanBanner = saved.clan && saved.clan.banner ? saved.clan.banner : null
        }
        const entities = {}
        for (const data of saved.buildings) {
            const b = spawnBuilding(data.typeId, data.team, data.x, data.z, data)
            Checkpoint.applyFields(b, data, Checkpoint.BUILDING_FIELDS)
            entities[data.entityId] = b
            if (b.tag === "player_fortress") playerFortress = b
            if (b.tag === "player_foundry") playerFoundry = b
            if (b.tag === "enemy_fortress") enemyFortress = b
        }
        for (const data of saved.units) {
            const u = spawnUnit(data.typeId, data.team, data.x, data.z, data)
            Checkpoint.applyFields(u, data, Checkpoint.UNIT_FIELDS)
            unstickUnit(u)
            entities[data.entityId] = u
            u.play(u.path.length ? "Walk" : "Idle")
        }
        for (const data of saved.units) {
            const u = entities[data.entityId]
            u.escortTarget = entities[data.escortTargetId] || null
            u.target = entities[data.targetId] || null
            u.primaryTarget = entities[data.primaryTargetId] || null
            u.gatherNode = entities[data.gatherNodeId] || null
        }
        for (const data of saved.buildings) entities[data.entityId].rallyTarget = entities[data.rallyTargetId] || null
        for (const data of saved.projectiles) {
            const p = projectileComp.createObject(world.projectileRoot, {x: data.x, z: data.z, y_: data.y_, damage: data.damage, speed: data.speed, target: entities[data.targetId] || null, shooter: entities[data.shooterId] || null})
            p.aim = Qt.vector3d(data.aim.x, data.aim.y, data.aim.z)
            p.hit.connect((target, damage, shooter) => game.dealDamage(shooter, target, damage))
            projectiles = projectiles.concat([p])
        }
        if (!playerFortress) playerFortress = buildings.find(b => b.alive && b.team === "player" && b.stats.dropOff) || null
        Checkpoint.applyFields(game, saved.counters, Checkpoint.COUNTER_FIELDS)
        economy = Checkpoint.clone(saved.economy); iron = economy.iron; enemyAI = Checkpoint.clone(saved.enemyAI)
        matchTime = saved.time; tutorial = Checkpoint.clone(saved.tutorial)
        for (const data of saved.objectives) {
            const o = Objectives.get(objectives, data.id)
            if (o) Checkpoint.applyFields(o, data, Checkpoint.OBJECTIVE_FIELDS)
        }
        objectives.events = []; objectives.rev++
        triggers.time = saved.triggers.time; triggers.fired = Checkpoint.clone(saved.triggers.fired)
        for (const data of saved.triggers.list) {
            const t = Triggers.find(triggers, data.id)
            if (t) Checkpoint.applyFields(t, data, Checkpoint.TRIGGER_FIELDS)
        }
        dialogue.state = Checkpoint.clone(saved.dialogue) || {pending: [], history: [], index: -1}; dialogue.revision++
        rebuildNavigation(); world.rig.applyState(saved.camera)
        _cameraMoved = true; refreshObjectives(); refreshTutorial()
        phase = "playing"; notice = ""; flash(Loc.tr("checkpoint.resumed"))
        return true
    }

    function quitToMenu() {
        clearWorld()
        phase = "title"
        frontend.screen = Campaign.isCampaignMission(currentMissionId) ? "campaign" : "menu"
    }
    Timer {   // --showcase: screenshot the showcase after the model loaded, then quit (desktop)
        running: Qt.application.arguments.indexOf("--showcase") >= 0 && game.phase === "showcase"
        interval: 4000; repeat: false
        onTriggered: { game.screenshot("showcase"); if (Qt.platform.os !== "wasm") Qt.callLater(function() { quitTimer.start() }) }
    }
    Timer { id: quitTimer; interval: 800; onTriggered: Qt.quit() }

    property var clanBuild: []
    property int clanDeliveries: 0
    property var clanBanner: null
    property bool bannerPlacing: false
    property var bannerPreview: null
    readonly property var clanSnapshot: Campaign.isCampaignMission(currentMissionId)
        ? {build: clanBuild, deliveries: clanDeliveries, banner: clanBanner} : null

    function editClan(id) {
        if (phase === "playing" || phase === "paused") return false
        const previous = progress.campaign.upgrades
        if (id === "") progress.campaign.upgrades = []
        else if (!Clan.buy(progress.campaign, id)) return false
        if (saveProgress()) return true
        progress.campaign.upgrades = previous
        frontend.progressRev++
        return false
    }

    function toggleBanner() {
        if (phase !== "playing" || !clanBuild.includes("rally_banner") || clanBanner) return
        attackMoveArmed = false
        bannerPlacing = !bannerPlacing
        bannerPreview = null
        if (bannerPlacing) flash(Loc.tr("clan.place_hint"))
        forceActiveFocus()
    }

    function validBannerGround(point) {
        return point && point.x >= 1 && point.z >= 1 && point.x <= mapSize - 1 &&
            point.z <= mapSize - 1 && !Nav.isBlocked(point.x, point.z)
    }

    function placeBanner(point) {
        if (phase !== "playing" || !bannerPlacing || clanBanner) return false
        if (!validBannerGround(point)) { flash(Loc.tr("clan.invalid_ground")); return false }
        clanBanner = {x: point.x, z: point.z, until: matchTime + Balance.clan.bannerSeconds}
        bannerPlacing = false
        bannerPreview = null
        return true
    }

    function startMatch(diff, def) {
        difficulty = diff || Balance.defaultDifficulty
        if (def) missionDef = def
        mission = Mission.load(missionDef, difficulty)
        clanBuild = Campaign.isCampaignMission(currentMissionId) ? Clan.build(progress.campaign) : []
        clanDeliveries = 0
        clanBanner = null
        bannerPlacing = false
        bannerPreview = null
        clearWorld()
        mapSize = mission.map.size
        Nav.init(mapSize, mapSize, navCell)
        pathfinder.columns = Nav.cols
        pathfinder.rows = Nav.rows
        economy = Economy.create(mission.player.iron)
        iron = economy.iron
        matchTime = 0
        tick = 0
        unitsLost = 0; unitsKilled = 0; unitsProduced = 0; buildingsLost = 0; buildingsDestroyed = 0
        message = ""
        pendingCheckpoint = ""
        dialogue.clear()
        objectives = Objectives.create(mission.objectives)
        triggers = Triggers.create(mission.triggers)
        tutorial = mission.tutorial.length ? Tutorial.create(mission.tutorial, progress.tutorial.completed) : null
        producedCounts = {}
        _cameraMoved = false; _wavesCompleted = 0
        _objRev = -1
        buildLevel()
        pathfinder.walkableData = Nav.walkableData()
        enemyCfg = mission.enemy ? Mission.enemyConfig(mission) : null
        enemyAI = enemyCfg ? EnemyAI.create(enemyCfg, difficulty) : null
        const cam = mission.map.camera
        world.rig.applyState({ px: cam.x, py: 0, pz: cam.z, yaw: cam.yaw, pitch: cam.pitch, distance: Math.min(30, cam.distance) })
        _camStart = { x: cam.x, z: cam.z, d: world.rig.goalDistance }
        phase = "playing"
        if (!audio.musicPlaying) audio.startMusic()
        refreshObjectives()
        refreshTutorial()
        gameEvent("missionStarted", { id: mission.id })
    }
    onPhaseChanged: {
        if (phase !== "playing") { bannerPlacing = false; bannerPreview = null; attackMoveArmed = false; world.rig.keyAway = 0; world.rig.keyRight = 0 }
        if (phase === "paused") audio.pauseMusic()
        else if (phase === "playing") { if (audio.musicPlaying) audio.resumeMusic(); else audio.startMusic() }
        else if (phase !== "victory" && phase !== "defeat") audio.stopMusic()
        if (phase === "playing" || phase === "showcase") frontend.screen = ""
        else if (phase === "paused") frontend.screen = "paused"
        else if (phase === "victory" || phase === "defeat") frontend.screen = phase === "victory" && currentMissionId === "m7_broken_crown" ? "epilogue" : "results"
        else if (phase === "title" && frontend.screen === "") frontend.screen = "menu"
    }

    function restartMatch() { startMatch(difficulty) }

    function clearWorld() {
        for (const p of projectiles) p.destroy()
        for (const u of units) u.destroy()
        for (const b of buildings) b.destroy()
        projectiles = []; units = []; buildings = []
        selection = []; hoveredEntity = null
        playerFortress = null; playerFoundry = null; enemyFortress = null
    }

    // Instantiates the mission's entity list. Buildings first (they block navigation cells),
    // then units. Reserved tags player_fortress / player_foundry / enemy_fortress fill the
    // convenience properties the HUD, autotest and keyboard shortcuts use.
    function buildLevel() {
        for (const e of mission.entities) {
            if (e.kind !== "building") continue
            const b = spawnBuilding(e.type, e.team, e.x, e.z, e)
            if (e.tag === "player_fortress") playerFortress = b
            else if (e.tag === "player_foundry") playerFoundry = b
            else if (e.tag === "enemy_fortress") enemyFortress = b
        }
        for (const e of mission.entities) if (e.kind === "unit") spawnUnit(e.type, e.team, e.x, e.z, e)
        if (!playerFortress) playerFortress = buildings.find(b => b.team === "player" && b.stats.dropOff) || null
    }

    function entityByTag(tag) {
        if (!tag) return null
        for (const b of buildings) if (b.tag === tag) return b
        for (const u of units) if (u.tag === tag) return u
        return null
    }

    // ---- entities --------------------------------------------------------------------------
    Component {
        id: unitComp
        UnitView { clanShieldCue: team === "player" && typeId === "orc_warrior" && game.clanBuild.includes("hold_the_line") && clanStill >= Balance.clan.stanceSeconds; highContrast: game.highContrastSelection; camYaw: world.rig.yaw; camPitch: world.rig.pitch; useModel: game.useModels; assetBase: game.assetBase }
    }
    Component {
        id: buildingComp
        BuildingView { highContrast: game.highContrastSelection; camYaw: world.rig.yaw; camPitch: world.rig.pitch; useModel: game.useModels; assetBase: game.assetBase }
    }
    Component {
        id: projectileComp
        Projectile { assetBase: game.assetBase; typeDef: Assets.projectiles.arrow }
    }

    // Rescue cages intentionally hold units on blocked cells; everything else snaps free.
    function isCagedSpawn(x, z) {
        for (const b of buildings) {
            if (!b.alive || !b.stats || !b.stats.rescue) continue
            if (Math.abs(x - b.x) <= b.footW / 2 && Math.abs(z - b.z) <= b.footD / 2) return true
        }
        return false
    }
    function navSpawnPoint(x, z, allowBlocked) {
        if (allowBlocked || !Nav.isBlocked(x, z)) return { x: x, z: z }
        const g = Nav.toGrid(x, z)
        const n = Nav.nearestWalkable(g.gx, g.gz, 12)
        if (!n) return { x: x, z: z }
        return Nav.toWorld(n.gx, n.gz)
    }
    function unstickUnit(u) {
        if (!u || !u.alive || !Nav.isBlocked(u.x, u.z) || isCagedSpawn(u.x, u.z)) return
        const p = navSpawnPoint(u.x, u.z, false)
        u.x = p.x; u.z = p.z
        if (u.guardOrigin) u.guardOrigin = { x: p.x, z: p.z }
    }

    function spawnUnit(typeId, team, x, z, def) {
        const stats = Object.assign({}, unitStatsFor(typeId, team))
        if (team === "player" && typeId === "goblin_worker" && clanBuild.includes("deep_pockets"))
            stats.carry = Clan.carry(stats.carry)
        stats.hp *= def && def.hpMultiplier ? def.hpMultiplier : 1
        stats.damage *= def && def.damageMultiplier ? def.damageMultiplier : 1
        const allowBlocked = !!(def && def.allowBlocked) || isCagedSpawn(x, z)
        const at = navSpawnPoint(x, z, allowBlocked)
        const u = unitComp.createObject(world.unitRoot, {
            entityId: nextEntityId++, typeId: typeId, team: team, tag: (def && def.tag) || "",
            typeDef: Assets.unit(typeId), stats: stats,
            cargoSpeed: team === "player" && typeId === "goblin_worker" && clanBuild.includes("trail_runners") ? 1 + Balance.clan.loadedSpeed : 1,
            staggerImmune: !!(def && (def.staggerImmune || (def.tag && team === "enemy"))),
            nameKey: def && def.nameKey ? def.nameKey : (def && def.tag === "rukhar" ? "speaker.rukhar" : ""),
            visualScale: def && def.visualScale ? def.visualScale : 1,
            x: at.x, z: at.z, heading: team === "enemy" ? 200 : 20
        })
        if (team === "enemy") { u.guardOrigin = {x: at.x, z: at.z}; u.patrolIndex = u.entityId % 4; u.patrolTimer = 1 + u.entityId % 4 }
        u.moveRequested.connect(onMoveRequested)
        const list = units.slice(); list.push(u); units = list
        return u
    }

    // Enemy units carry the difficulty's hp/damage scale (Story softer, Warchief harder).
    function unitStatsFor(typeId, team) {
        const base = Balance.units[typeId] || {}
        if (team !== "enemy" || !mission) return base
        const d = mission.difficultyValues
        if (d.enemyHpScale === 1 && d.enemyDamageScale === 1) return base
        const out = Object.assign({}, base)
        out.hp = Math.round(base.hp * d.enemyHpScale); out.damage = Math.round(base.damage * d.enemyDamageScale * 10) / 10
        return out
    }

    function spawnBuilding(typeId, team, x, z, def) {
        const stats = Balance.buildings[typeId] || {}
        const b = buildingComp.createObject(world.buildingRoot, {
            entityId: nextEntityId++, typeId: typeId, team: team, tag: (def && def.tag) || "",
            typeDef: Assets.building(typeId) || {}, stats: stats,
            x: x, z: z, hp: (stats.hp || 0) * (def && def.hpFraction !== undefined ? def.hpFraction : 1), maxHp: stats.hp || 0,
            iron: def && def.iron !== undefined ? def.iron : (stats.iron || 0),
            rally: def && def.rally ? { x: def.rally.x, z: def.rally.z } : null,
            productionEnabled: !(def && def.productionEnabled === false),
            queue: (stats.produces && stats.produces.length) || stats.enemyProducer ? Production.createQueue(5) : null
        })
        if (stats.footprint) Nav.blockRect(x - stats.footprint.w / 2, z - stats.footprint.d / 2,
                                           x + stats.footprint.w / 2, z + stats.footprint.d / 2)
        const list = buildings.slice(); list.push(b); buildings = list
        return b
    }

    function onMoveRequested(unit, point) {
        if (!point) { unit.moveAlong([]); return }
        unit.moveAlong(Nav.findPath(pathfinder, unit.x, unit.z, point.x, point.z))
    }

    function removeEntity(e) {
        if (e.isUnit) { units = units.filter(u => u !== e) }
        else { buildings = buildings.filter(b => b !== e) }
        if (selection.indexOf(e) >= 0) setSelection(selection.filter(s => s !== e))
        if (hoveredEntity === e) hoveredEntity = null
        for (const u of units) if (u.target === e) { u.target = null; if (u.order === "attack") u.order = "idle" }
        e.destroy()
    }

    // ---- helpers for the HUD ---------------------------------------------------------------
    function unitName(t) { return Loc.has("unit." + t) ? Loc.tr("unit." + t) : (Balance.units[t] ? Balance.units[t].name : t) }
    function entityName(e) {
        if (!e) return ""
        if (e.isUnit && e.nameKey) return Loc.trOr(e.nameKey)
        const key = (e.isUnit ? "unit." : "building.") + e.typeId
        return Loc.has(key) ? Loc.tr(key) : (e.typeDef && e.typeDef.displayName) || e.typeId
    }
    readonly property bool abilitiesEnabled: mission !== null && mission.abilities
    function attackDamage(attacker, target) {
        return Combat.damageFor(attacker.stats, target) * (attacker.isUnit ? Abilities.damageMultiplier(attacker) : 1)
    }
    readonly property var abilityContext: ({
        iron: () => game.economy.iron,
        spend: (amount) => { if (!Economy.canAfford(game.economy, amount)) return false; Economy.spend(game.economy, amount); game.iron = game.economy.iron; return true },
        repairTarget: (unit, range) => game.buildings.filter(b => b.alive && b.team === "player" && b.maxHp > 0 && b.hp < b.maxHp && Combat.gap(unit, b) <= range).sort((a,b) => a.hp / a.maxHp - b.hp / b.maxHp)[0] || null,
        targets: (unit, radius) => game.hostilesFor(unit).filter(t => Combat.isValidTarget(t) && Combat.gap(unit, t) <= radius),
        damage: (unit, target, amount) => game.dealDamage(unit, target, amount)
    })
    function unitRank(unit) { return Abilities.rank(unit.experience || 0) }
    function abilityDefinition(typeId) { return Abilities.definition(typeId) }
    function abilityStatus(typeId) {
        void tick
        const casters = selectedPlayerUnits.filter(u => u.typeId === typeId)
        let fallback = {ready: false, reason: "ability.unavailable", seconds: 0}
        for (const unit of casters) {
            const status = Abilities.status(unit, abilityContext)
            if (status.ready) return status
            if (!fallback.seconds || status.seconds < fallback.seconds) fallback = status
        }
        return fallback
    }
    function activateAbility(typeId) {
        if (phase !== "playing" || !abilitiesEnabled) return
        let used = false
        for (const unit of selectedPlayerUnits.filter(u => u.typeId === typeId)) {
            if (!Abilities.cast(unit, abilityContext)) continue
            unit.play(typeId === "goblin_worker" ? "Gather" : "Attack")
            gameEvent("abilityUsed", {unitType: typeId, tag: unit.tag})
            if (typeId === "ironhide_ogre") world.moveMarker.showAt(unit.x, unit.z, "#f4d27c")
            used = true
        }
        if (used) audio.play(typeId === "ironhide_ogre" ? "ogre_hit" : typeId === "goblin_worker" ? "deposit" : "attack_order", 0.7)
    }

    function unitCost(t) { return Balance.units[t] ? Balance.units[t].cost : 0 }
    function unitBuildTime(t) { return Balance.units[t] ? Balance.units[t].buildTime : 0 }
    function queueProgress(b) { void tick; return b && b.queue ? Production.headProgress(b.queue) : 0 }
    function queueLength(b) { void tick; return b && b.queue ? b.queue.items.length : 0 }

    // ---- selection & picking -----------------------------------------------------------------
    function entityOf(obj) {
        let o = obj
        for (let guard = 0; o && guard < 12; ++guard) {
            if (o.isUnit === true || o.isBuilding === true) return o
            o = o.parent
        }
        return null
    }

    function entityAtScreen(sx, sy) {
        const p = nav.pickAt(sx, sy)
        if (p && p.object) {
            const hit = entityOf(p.object)
            if (hit && (hit.isUnit ? hit.alive : hit.typeId !== "iron_scrap" || hit.iron > 0)) return hit
        }
        // screen-space capsule fallback for units (placeholders, gaps between limbs)
        let best = null, bestD = 1e9
        for (const u of units) {
            if (!u.alive) continue
            const feet = world.mapFrom3DScene(u.scenePosition)
            const head = world.mapFrom3DScene(Qt.vector3d(u.scenePosition.x, u.scenePosition.y + u.bodyHeight, u.scenePosition.z))
            const halfW = Math.max(8, Math.abs(feet.y - head.y) * 0.28)
            const cx = (feet.x + head.x) / 2
            const top = Math.min(feet.y, head.y) - 4, bottom = Math.max(feet.y, head.y) + 4
            if (Math.abs(sx - cx) <= halfW && sy >= top && sy <= bottom) {
                const d = Math.abs(sx - cx) + Math.abs(sy - (top + bottom) / 2) * 0.2
                if (d < bestD) { bestD = d; best = u }
            }
        }
        return best
    }

    function setSelection(list) {
        attackMoveArmed = false
        for (const e of selection) e.selected = false
        selection = list
        for (const e of selection) e.selected = true
        if (list.length) audio.play("select", 0.6)
        if (list.length === 1 && triggers) gameEvent("entitySelected", { tag: list[0].tag, entityType: list[0].typeId, team: list[0].team })
    }

    function selectAllOfType(typeId, team, additive) {
        const same = units.filter(u => u.alive && u.team === team && u.typeId === typeId)
        if (!same.length) return
        if (!additive) { setSelection(same); return }
        const list = selection.filter(e => e.isUnit).slice()
        for (const u of same) if (list.indexOf(u) < 0) list.push(u)
        setSelection(list)
    }

    function selectAt(sx, sy, additive) {
        const e = entityAtScreen(sx, sy)
        if (!additive) { setSelection(e ? [e] : []); return }
        if (!e) return
        const idx = selection.indexOf(e)
        const list = selection.slice()
        if (idx >= 0) list.splice(idx, 1); else if (!e.isBuilding) list.push(e)
        setSelection(list)
    }

    // Double-click / double-tap a friendly unit: select every living unit of that type.
    function selectTypeAt(sx, sy, additive) {
        const e = entityAtScreen(sx, sy)
        if (e && e.isUnit && e.team === "player" && e.alive) {
            selectAllOfType(e.typeId, "player", additive)
            return true
        }
        return false
    }

    function selectInRect(x0, y0, x1, y1, additive) {
        const left = Math.min(x0, x1), right = Math.max(x0, x1)
        const top = Math.min(y0, y1), bottom = Math.max(y0, y1)
        const list = additive ? selection.filter(e => e.isUnit) : []
        for (const u of units) {
            if (!u.alive || u.team !== "player") continue
            const s = world.mapFrom3DScene(Qt.vector3d(u.scenePosition.x, u.scenePosition.y + 0.9, u.scenePosition.z))
            if (s.x >= left && s.x <= right && s.y >= top && s.y <= bottom && list.indexOf(u) < 0) list.push(u)
        }
        if (list.length === 0 && !additive) { selectAt(x1, y1, false); return }
        setSelection(list)
    }

    function updateHover(sx, sy) {
        const e = entityAtScreen(sx, sy)
        if (hoveredEntity === e) return
        if (hoveredEntity) hoveredEntity.hovered = false
        hoveredEntity = e
        if (e) e.hovered = true
    }

    readonly property var selectedPlayerUnits: selection.filter(e => e.isUnit && e.team === "player" && e.alive)

    // ---- touch ----------------------------------------------------------------------------
    // Set when the first touch-synthesized press arrives (or on phone/tablet platforms):
    // taps become "smart taps", the HUD grows touch buttons. Mouse users are unaffected.
    property bool touchMode: Qt.platform.os === "android" || Qt.platform.os === "ios"

    // Double-tap tracking for touch: second tap on the same friendly unit selects its type.
    property real _tapMs: 0
    property var _tapEntity: null

    // A single tap on the world: select own things, otherwise do the obvious order.
    function smartTap(sx, sy) {
        const tapped = entityAtScreen(sx, sy)
        const now = Date.now()
        if (tapped && tapped.isUnit && tapped.team === "player" && tapped.alive
                && _tapEntity === tapped && (now - _tapMs) < 400) {
            _tapMs = 0; _tapEntity = null
            selectAllOfType(tapped.typeId, "player", false)
            return
        }
        _tapMs = now
        _tapEntity = tapped
        const info = {
            units: selectedPlayerUnits.length,
            producer: selectedProducer,
            soleUnit: selection.length === 1 && selection[0].isUnit && selection[0].team === "player" ? selection[0] : null
        }
        const d = Touch.decide(tapped, info, nav.groundAt(sx, sy) !== null)
        switch (d.action) {
        case "select":   setSelection([d.entity]); break
        case "deselect": setSelection([]); break
        case "order":    issueOrder(sx, sy); break
        case "rally":    setRally(selectedProducer, tapped, nav.groundAt(sx, sy)); break
        default: break
        }
    }

    function selectArmy() {
        setSelection(units.filter(u => u.alive && u.team === "player" && u.typeId !== "goblin_worker"))
        if (selection.length === 0) flash("no army yet - produce warriors at the War Foundry")
    }
    function selectWorkers() {
        setSelection(units.filter(u => u.alive && u.team === "player" && u.typeId === "goblin_worker"))
    }

    // ---- commands ----------------------------------------------------------------------------
    readonly property var selectedProducer: {
        for (const e of selection) if (e.isBuilding && e.team === "player" && e.queue) return e
        return null
    }

    function issueOrder(sx, sy) {
        const target = entityAtScreen(sx, sy)
        const g = nav.groundAt(sx, sy)
        const mine = selectedPlayerUnits
        if (mine.length === 0) {
            if (selectedProducer) setRally(selectedProducer, target, g)
            return
        }
        if (target && target.isUnit && target.team === "player") { orderEscort(mine, target); return }
        if (target && target.team === "enemy") { orderAttack(mine, target); return }
        if (target && target.isBuilding && target.stats.resource) { orderGather(mine, target, g); return }
        if (target && target.isBuilding && target.team === "player" && target.stats.dropOff) { orderReturn(mine, g); return }
        if (g) orderMove(mine, g)
    }

    // Rally point of a producer: where finished units go. A deposit as target means new
    // workers start gathering there (or at the next deposit once it is depleted).
    function setRally(b, target, g) {
        if (target && target.isBuilding && target.stats.resource) {
            b.rallyTarget = target
            b.rally = Combat.approachPoint(b, target, 1.0)
            flash(b.typeDef.displayName + ": new " + (b.typeId === "clan_fortress" ? "workers gather at this deposit" : "units rally at the deposit"))
        } else if (target === b) {
            b.rallyTarget = null; b.rally = null
            flash(b.typeDef.displayName + ": rally point cleared")
        } else if (g) {
            b.rallyTarget = null
            b.rally = { x: Math.max(1, Math.min(mapSize - 1, g.x)), z: Math.max(1, Math.min(mapSize - 1, g.z)) }
            flash(b.typeDef.displayName + ": rally point set")
        } else return
        b.rallyRev++
        world.moveMarker.showAt(b.rally ? b.rally.x : b.x, b.rally ? b.rally.z : b.z, "#e0b24a")
        audio.play("move")
    }

    property bool attackMoveArmed: false
    function armAttackMove() {
        if (phase !== "playing" || !selectedPlayerUnits.some(u => u.typeId !== "goblin_worker")) return
        attackMoveArmed = !attackMoveArmed
        if (attackMoveArmed) flash(Loc.tr("orders.attack_hint"))
    }
    function orderAttackMove(list, point) {
        const spots = Nav.distribute(point.x, point.z, list.length, 1.5)
        for (let i = 0; i < list.length; ++i) {
            const u = list[i]
            if (u.typeId === "goblin_worker") { orderMove([u], spots[i]); continue }
            Gather.stop(u); Tactics.reset(u); u.order = "attackMove"; u.orderPoint = spots[i]
            u.moveTo(spots[i])
        }
        world.moveMarker.showAt(point.x, point.z, "#c9432e")
        gameEvent("orderIssued", {kind: "attackMove", count: list.length}); audio.play("attack_order")
    }
    function orderEscort(list, target) {
        let count = 0
        for (const u of list) {
            if (u === target || u.typeId === "goblin_worker") continue
            Gather.stop(u); Tactics.reset(u); u.stop(); u.order = "escort"; u.escortTarget = target; count++
        }
        if (count) { flash(Loc.tr("orders.escort_hint", {name: entityName(target)})); gameEvent("orderIssued", {kind: "escort", count: count, tag: target.tag}) }
    }

    function orderMove(list, g) {
        gameEvent("orderIssued", { kind: "move", count: list.length })
        const dests = Nav.distribute(g.x, g.z, list.length, 1.5)
        let unreachable = 0
        for (let i = 0; i < list.length; ++i) {
            const u = list[i]
            Gather.stop(u); Tactics.reset(u); u.order = "move"; u.orderPoint = dests[i]
            const path = Nav.findPath(pathfinder, u.x, u.z, dests[i].x, dests[i].z)
            if (path.length === 0) { unreachable++; u.order = "idle"; continue }
            u.moveAlong(path)
        }
        world.moveMarker.showAt(g.x, g.z, unreachable === 0 ? "#e0b24a" : "#c9432e")
        if (unreachable) { flash(unreachable + " unit(s): destination unreachable"); audio.play("invalid") }
        else audio.play("move")
    }

    function orderAttack(list, target) {
        gameEvent("orderIssued", { kind: "attack", count: list.length, tag: target.tag, entityType: target.typeId })
        for (const u of list) {
            Gather.stop(u); Tactics.reset(u)
            u.order = "attack"; u.target = target; u.chaseOrigin = null; u.repathTimer = 0
            u.moveTo(Combat.approachPoint(u, target, attackStandoff(u)))
        }
        world.moveMarker.showAt(target.x, target.z, "#c9432e")
        target.hitFlash = Math.max(target.hitFlash, 0.5)
        audio.play("attack_order")
    }

    function orderGather(list, node, g) {
        gameEvent("orderIssued", { kind: "gather", count: list.length, tag: node.tag })
        let workers = 0
        for (const u of list) {
            if (u.typeId !== "goblin_worker") { if (g) { Tactics.reset(u); u.order = "move"; u.target = null; u.moveTo(Nav.distribute(g.x, g.z, 1, 1)[0]) }; continue }
            Tactics.reset(u); u.order = "gather"; u.target = null
            Gather.start(u, node)
            workers++
        }
        world.moveMarker.showAt(node.x, node.z, "#9ab0c0")
        if (workers === 0) { flash("only goblin workers can gather iron"); audio.play("invalid") }
        else audio.play("move")
    }

    function orderReturn(list, g) {
        gameEvent("orderIssued", { kind: "return", count: list.length })
        let returning = 0
        for (const u of list) {
            if (u.typeId === "goblin_worker" && Gather.returnHome(u)) { Tactics.reset(u); u.order = "gather"; returning++ }
            else if (g) { Gather.stop(u); Tactics.reset(u); u.order = "move"; u.target = null; u.moveTo(g) }
        }
        if (returning) flash(returning + " worker(s) returning iron")
    }

    function orderStop(list) {
        for (const u of list) { Gather.stop(u); Tactics.reset(u); u.target = null; u.order = "idle"; u.stop(); u.play("Idle") }
    }

    function produce(building, typeId) {
        if (!building || !building.queue) return
        if (!building.productionEnabled) { flash(building.typeDef.displayName + " is not operational yet"); audio.play("invalid"); return }
        const r = Production.enqueue(building.queue, building.typeId, typeId, economy)
        iron = economy.iron
        if (!r.ok) { flash(r.reason); audio.play("invalid") } else { audio.play("select", 0.5); gameEvent("productionQueued", { unitType: typeId, tag: building.tag }) }
        tick++
    }

    function cancelProduction(building) {
        if (!building || !building.queue) return
        Production.cancelLast(building.queue, economy)
        iron = economy.iron
        tick++
    }

    function attackStandoff(u) {
        const s = u.stats
        return s.range > 0 ? (s.preferredRange || s.range * 0.8) : Balance.meleeReach * 0.6
    }

    function flash(text) { message = text; messageTimer.restart() }
    Timer { id: messageTimer; interval: 2600; onTriggered: game.message = "" }

    // ---- simulation --------------------------------------------------------------------------
    property real _acc: 0
    property int _frames: 0
    property real _fpsClock: 0
    property real stepMs: 0
    property real frameMs: 0

    FrameAnimation {
        running: game.phase === "playing"
        onTriggered: {
            const dt = Math.min(frameTime, 0.25)
            game._acc += dt
            let guard = 0
            while (game._acc >= game.simStep && guard++ < 8) {
                const t0 = Date.now()
                for (let s = 0; s < game.simSpeed; ++s) game.step(game.simStep)
                game.stepMs = game.stepMs * 0.9 + (Date.now() - t0) * 0.1
                game._acc -= game.simStep
            }
            if (guard >= 8) game._acc = 0
            game.frameMs = game.frameMs * 0.9 + dt * 1000 * 0.1
            world.rig.tickKeyboard(dt)
            game._frames++; game._fpsClock += dt
            if (game._fpsClock >= 0.5) { game.fps = game._frames / game._fpsClock; game._frames = 0; game._fpsClock = 0 }
        }
    }
    FrameAnimation {   // camera keys keep working while paused / in menus
        running: game.phase !== "playing" && game.phase !== "title"
        onTriggered: world.rig.tickKeyboard(Math.min(frameTime, 0.1))
    }

    function step(dt) {
        matchTime += dt
        tick++
        for (const unit of units) if (unit.alive) Abilities.step(unit, dt)
        const tracked = clanBuild.includes("hold_the_line") || clanBuild.includes("breakthrough")
            ? units.filter(u => u.alive && Clan.warrior(u)).map(u => ({unit: u, x: u.x, z: u.z, walking: u.path.length > 0})) : []
        Steer.step(units, dt, matchTime)
        for (const entry of tracked) {
            const u = entry.unit
            const distance = Combat.dist(u, entry)
            const moved = distance > Balance.clan.movementEpsilon
            u.clanStill = moved ? 0 : u.clanStill + dt
            if (moved && entry.walking && matchTime >= u.breakthroughReadyAt)
                u.clanAdvance = Math.min(u.clanAdvance + distance, Clan.warriorLength() * Balance.clan.advanceLengths)
        }
        stepWorkers(dt)
        stepCombat(dt)
        stepTowers(dt)
        Environment.step(mission.hazards || [], units, matchTime, dt, (u, amount) => dealDamage(null, u, amount))
        stepProduction(dt)
        stepEnemy(dt)
        stepProjectiles(dt)
        stepDeaths(dt)
        for (const e of units) if (e.hitFlash > 0) e.hitFlash = Math.max(0, e.hitFlash - dt * 3)
        for (const e of buildings) if (e.hitFlash > 0) e.hitFlash = Math.max(0, e.hitFlash - dt * 3)
        iron = economy.iron
        stepMission(dt)
    }

    // ---- mission logic: events -> triggers -> actions; objectives -> victory --------------------
    readonly property var missionQuery: ({
        entityByTag: (tag) => game.entityByTag(tag),
        countUnits: (team, type) => game.units.filter(u => u.alive && u.team === team && (!type || u.typeId === type)).length,
        units: (team, type) => game.units.filter(u => u.alive && (!team || u.team === team) && (!type || u.typeId === type)),
        iron: () => game.economy.iron,
        produced: (team, type) => { let n = 0; for (const k in game.producedCounts) { const [t, ty] = k.split("/"); if (t === team && (!type || ty === type)) n += game.producedCounts[k] } return n }
    })
    readonly property var triggerContext: ({
        query: missionQuery,
        objectiveComplete: (id) => { const o = game.objectives && Objectives.get(game.objectives, id); return !!o && o.state === "complete" },
        actions: {
            message:           (a) => flash(Loc.trOr(a.text)),
            showDialogue:      (a) => dialogue.enqueue(a),
            playAudio:         (a) => audio.play(a.sound, a.volume === undefined ? 1 : a.volume),
            completeObjective: (a) => Objectives.complete(objectives, a.id, matchTime),
            failObjective:     (a) => Objectives.fail(objectives, a.id, matchTime),
            addObjective:      (a) => Objectives.add(objectives, a),
            progressObjective: (a) => a.delta !== undefined ? Objectives.addProgress(objectives, a.id, a.delta, a.target, matchTime)
                                                             : Objectives.setProgress(objectives, a.id, a.current, a.target, matchTime),
            addResources:      (a) => { Economy.deposit(economy, a.amount); iron = economy.iron },
            spawnUnits:        (a) => spawnGroup(a),
            startWave:         (a) => { if (enemyAI) enemyAI.nextWaveAt = matchTime },
            endMission:        (a) => endMatch(a.result),
            revealArea:        (a) => {},                       // no fog of war yet (documented no-op)
            enableProduction:  (a) => setProductionEnabled(a.tag, a.enabled !== false),
            setOwner:          (a) => setOwner(a.tag, a.team),
            removeObstacle:    (a) => removeObstacle(a.tag),
            unlockAbility:     (a) => console.log("unlockAbility: abilities arrive in milestone 4"),
            activateCheckpoint:(a) => { pendingCheckpoint = a.id || "phase" }
        }
    })

    function gameEvent(type, payload) {
        if (!triggers) return
        const ev = Object.assign({ type: type, time: matchTime }, payload || {})
        Triggers.handle(triggers, ev, triggerContext)
        if (tutorial) { Tutorial.handle(tutorial, ev); pumpTutorialEvents() }
        pumpObjectiveEvents()
    }

    // ---- tutorial (Tutorial.js): steps complete through the same events; HUD shows one at a time
    function pumpTutorialEvents() {
        if (!tutorial) return
        const evs = Tutorial.drain(tutorial)
        for (const e of evs) {
            if (e.type === "tutorialFinished" && !e.skipped && !progress.tutorial.completed) { progress.tutorial.completed = true; saveProgress() }
            if (e.type === "tutorialFinished" && e.skipped) { progress.tutorial.skipped = true; saveProgress() }
            Triggers.handle(triggers, Object.assign({ time: matchTime }, e), triggerContext)
        }
        if (evs.length) refreshTutorial()
    }
    function refreshTutorial() {
        const st = tutorial ? Tutorial.current(tutorial) : null
        tutorialText = st ? Loc.trOr(st.text, {up: Controls.keyLabel(keyBindings.up), left: Controls.keyLabel(keyBindings.left), down: Controls.keyLabel(keyBindings.down), right: Controls.keyLabel(keyBindings.right)}) : ""
        tutorialHighlight = st ? (st.highlight || "") : ""
        tutorialIndex = tutorial ? tutorial.index : 0
        tutorialTotal = tutorial ? Tutorial.total(tutorial) : 0
    }
    function skipTutorial() { if (tutorial) { Tutorial.skip(tutorial); pumpTutorialEvents() } }

    // objective state changes are game events too (triggers can chain on them)
    function pumpObjectiveEvents() {
        if (!objectives) return
        let guard = 0
        while (objectives.events.length && guard++ < 20) {
            const evs = Objectives.drain(objectives)
            for (const e of evs) {
                const ev = Object.assign({ time: matchTime }, e)
                if (e.type === "objectiveCompleted" || e.type === "objectiveFailed") Triggers.handle(triggers, ev, triggerContext)
                if (tutorial) Tutorial.handle(tutorial, ev)
            }
        }
        if (tutorial) pumpTutorialEvents()
    }

    function stepMission(dt) {
        if (!triggers || !objectives || phase !== "playing") return
        Triggers.step(triggers, dt, triggerContext)
        if (phase !== "playing") return
        Objectives.step(objectives, missionQuery, matchTime)
        if (tutorial) { if (Tutorial.step(tutorial, dt, missionQuery)) pumpTutorialEvents() }
        if (!_cameraMoved && _camStart && matchTime > 1.0) {       // the rig eases into place during the first frames
            const p = world.rig.pivot
            if (Math.abs(p.x - _camStart.x) + Math.abs(p.z - _camStart.z) > 4 || Math.abs(world.rig.distance - _camStart.d) > 4) { _cameraMoved = true; gameEvent("cameraMoved", {}) }
        }
        stepWaves()
        pumpObjectiveEvents()
        if (objectives.rev !== _objRev) refreshObjectives()
        if (phase === "playing" && mission.victory.auto && Objectives.allPrimaryComplete(objectives)) endMatch("victory")
        else if (phase === "playing" && Objectives.anyPrimaryFailed(objectives)) endMatch("defeat")
        if (pendingCheckpoint && phase === "playing") { const id = pendingCheckpoint; pendingCheckpoint = ""; saveCheckpoint(id) }
    }

    function refreshObjectives() {
        _objRev = objectives.rev
        objectiveText = Objectives.primaryText(objectives, (k, args) => Loc.trOr(k, args))
        objectiveRows = Objectives.visible(objectives).map(o => ({ id: o.id, text: o.text, textArgs: o.textArgs, state: o.state, optional: o.optional,
                                                                   current: o.current, target: o.target, showCount: !!(o.target > 0 && !(o.progress && o.progress.type === "entityHp")) }))
    }

    // waveCompleted: every unit of the latest launched wave is dead
    function stepWaves() {
        const completed = EnemyAI.completedWaves(enemyAI, _wavesCompleted, units)
        if (!completed.length) return
        _wavesCompleted = completed[completed.length - 1]
        for (const wave of completed) gameEvent("waveCompleted", { wave: wave })
    }

    function spawnGroup(a) {
        const target = entityByTag(a.attack)
        for (const s of a.units) {
            const u = spawnUnit(s.type, s.team || a.team || "enemy", s.x !== undefined ? s.x : a.x, s.z !== undefined ? s.z : a.z, s)
            if (target && u.team !== target.team) { u.inWave = u.team === "enemy"; u.order = "attackMove"; u.primaryTarget = target; u.target = target; u.repathTimer = 0 }
        }
    }

    function rebuildNavigation() {
        Nav.init(mapSize, mapSize, navCell)
        for (const b of buildings) if (b.alive && b.stats.footprint)
            Nav.blockRect(b.x - b.footW / 2, b.z - b.footD / 2, b.x + b.footW / 2, b.z + b.footD / 2)
        pathfinder.walkableData = Nav.walkableData()
    }
    function removeObstacle(tag) {
        const b = entityByTag(tag)
        if (!b || !b.isBuilding || !b.alive) return
        b.alive = false
        rebuildNavigation()
    }
    function setOwner(tag, team) {
        const entity = entityByTag(tag)
        if (!entity || !entity.alive) return
        if (entity.isUnit) { entity.stop(); entity.target = null; entity.primaryTarget = null; entity.order = "idle" }
        entity.team = team
        if (entity.isBuilding && team === "player" && entity.stats.dropOff && !playerFortress) playerFortress = entity
        gameEvent("entityOwnerChanged", {tag: tag, team: team})
    }
    function stepTowers(dt) {
        for (const b of buildings) {
            if (!b.alive || b.team === "neutral" || !b.stats.damage) continue
            b.cooldown = Math.max(0, b.cooldown - dt)
            if (b.cooldown > 0) continue
            const target = Combat.acquireTarget(b, units, b.stats.range)
            if (target) { fireProjectile(b, target); b.cooldown = b.stats.cooldown; audio.play("arrow_shot", 0.4) }
        }
    }

    function setProductionEnabled(tag, on) {
        const b = entityByTag(tag)
        if (b && b.isBuilding) b.productionEnabled = on
    }

    // workers
    readonly property var gatherCtx: ({
        stats: Balance.units.goblin_worker,
        gap: Combat.gap,
        approach: (w, node) => Combat.approachPoint(w, node, 0.25),
        findDropOff: (w) => game.buildings.filter(b => b.alive && b.team === "player" && b.stats.dropOff).sort((a, b) => Combat.dist(w, a) - Combat.dist(w, b))[0] || null,
        findDeposit: (w) => game.nearestDeposit(w),
        deposit: (w, amount) => game.deliverIron(w, amount)
    })
    function deliverIron(worker, amount) {
        Economy.deposit(economy, amount)
        if (clanBuild.includes("war_chest") && amount >= worker.stats.carry) {
            clanDeliveries++
            if (clanDeliveries >= Balance.clan.deliveries) {
                clanDeliveries = 0
                Economy.deposit(economy, Balance.units.orc_warrior.cost * Balance.clan.chestFraction)
            }
        }
        iron = economy.iron
        audio.play("deposit", 0.7)
        gameEvent("resourceDeposited", {amount: amount, total: economy.gathered})
    }

    function nearestDeposit(w) {
        let best = null, bestD = 1e9
        for (const b of buildings) {
            if (!b.stats.resource || b.iron <= 0) continue
            const d = Combat.gap(w, b)
            if (d < bestD) { bestD = d; best = b }
        }
        return best
    }
    function stepWorkers(dt) {
        for (const u of units) {
            if (!u.alive || u.typeId !== "goblin_worker" || u.team !== "player") continue
            if (Gather.isActive(u)) Gather.step(u, dt, gatherCtx)
            if (u.gatherState === "gathering" && u.prevGatherState !== "gathering") audio.play("gather", 0.5)
            u.prevGatherState = u.gatherState
        }
    }

    // combat
    function hostilesFor(u) {
        const out = []
        for (const o of units) if (o.alive && o.team !== u.team) out.push(o)
        for (const b of buildings) if (b.alive && b.team !== "neutral" && b.team !== u.team && !b.untargetable) out.push(b)
        return out
    }
    property real _aggroClock: 0
    function stepCombat(dt) {
        _aggroClock += dt
        const scan = _aggroClock >= 0.2
        if (scan) _aggroClock = 0
        const candidates = units.concat(buildings)
        for (const unit of units) {
            if (!unit.alive || unit.staggerUntil > matchTime) continue
            const rallied = clanBanner && matchTime < clanBanner.until && Clan.warrior(unit) &&
                Combat.dist(unit, clanBanner) <= Clan.bannerRadius()
            Tactics.step(unit, dt, scan, candidates, (u, target) => {
                if (u.stats.range > 0) { fireProjectile(u, target); audio.play("arrow_shot", 0.6) }
                else {
                    breakthrough(u, target)
                    dealDamage(u, target, attackDamage(u, target))
                    audio.play(u.typeId === "ironhide_ogre" ? "ogre_hit" : "melee_hit", 0.7)
                }
            }, point => point.x >= 1 && point.z >= 1 && point.x <= mapSize - 1 && point.z <= mapSize - 1 && !Nav.isBlocked(point.x, point.z),
            rallied ? 1 + Balance.clan.bannerSpeed : 1)
        }
    }

    function breakthrough(unit, target) {
        if (!clanBuild.includes("breakthrough") || !Clan.warrior(unit) ||
                unit.clanAdvance < Clan.warriorLength() * Balance.clan.advanceLengths ||
                matchTime < unit.breakthroughReadyAt || !target.isUnit || target.team !== "enemy" || target.staggerImmune) return
        target.staggerUntil = matchTime + Balance.clan.staggerSeconds
        unit.clanAdvance = 0
        unit.breakthroughReadyAt = matchTime + Balance.clan.breakthroughCooldown
    }

    function dealDamage(attacker, target, amount) {
        if (!target || !target.alive) return
        if (target.isUnit) amount *= Abilities.incomingMultiplier(target) * Clan.frontlineDamage(target, attacker, clanBuild)
        const killed = Combat.applyDamage(target, amount)
        if (attacker) Tactics.alert(target, attacker, units)
        target.hitFlash = 1
        if (target.isUnit && target.clip !== "Attack" && !killed) target.play("Hit")
        if (killed) onKilled(target, attacker)
    }

    function onKilled(target, attacker) {
        if (currentMissionId !== "classic_siege" && attacker && attacker.isUnit && attacker.team === "player") attacker.experience += target.isUnit ? 1 : 2
        if (target.isUnit) {
            if (phase === "playing" && attacker && attacker.team === "player" && target.team === "enemy" &&
                    clanBuild.includes("scrap_pickers") && !target.staggerImmune)
                spawnBuilding("iron_scrap", "neutral", target.x, target.z,
                              {iron: Math.max(1, Math.round(Balance.units.goblin_worker.carry * Balance.clan.scrapFraction))})
            target.die()
            audio.play("death", 0.7)
            if (target.team === "player") unitsLost++; else unitsKilled++
            if (selection.indexOf(target) >= 0) setSelection(selection.filter(s => s !== target))
        } else {
            target.hitFlash = 1
            audio.play("building_destroyed")
            if (target.team === "player") { buildingsLost++; flash(target.typeDef.displayName + " destroyed!") }
            else { buildingsDestroyed++; flash("Enemy " + target.typeDef.displayName + " destroyed!") }
            rebuildNavigation()
        }
        gameEvent("entityDestroyed", { tag: target.tag, entityType: target.typeId, team: target.team, isUnit: target.isUnit === true,
                                       byTeam: attacker ? attacker.team : "", byType: attacker ? attacker.typeId : "" })
    }

    function fireProjectile(shooter, target) {
        const p = projectileComp.createObject(world.projectileRoot, {
            x: shooter.x, z: shooter.z, y_: shooter.isBuilding ? 5 : 1.4, target: target, shooter: shooter,
            damage: attackDamage(shooter, target), speed: shooter.stats.projectileSpeed || 20
        })
        p.aim = Qt.vector3d(target.x, 1.0, target.z)
        p.hit.connect((t, dmg, s) => { game.dealDamage(s, t, dmg); audio.play("arrow_hit", 0.5) })
        const list = projectiles.slice(); list.push(p); projectiles = list
    }

    function stepProjectiles(dt) {
        let finished = false
        for (const p of projectiles) { p.step(dt); if (p.done) finished = true }
        if (finished) {
            const keep = [], gone = []
            for (const p of projectiles) (p.done ? gone : keep).push(p)
            projectiles = keep
            for (const p of gone) p.destroy()
        }
    }

    function stepDeaths(dt) {
        const gone = []
        for (const u of units) if (!u.alive) { u.deathTimer += dt; if (u.deathTimer >= Balance.match.deathLinger) gone.push(u) }
        for (const b of buildings) if (!b.alive && b.maxHp > 0) { b.hitFlash = Math.max(b.hitFlash, 0.3) }
        for (const u of gone) removeEntity(u)
    }

    // production
    function stepProduction(dt) {
        for (const b of buildings) {
            if (!b.alive || !b.queue) continue
            const done = Production.step(b.queue, dt)
            if (done) {
                // spawn at the building's edge, then walk to the rally point / start gathering
                const door = { x: b.x, z: b.z + b.footD / 2 + 1.2 }
                const spawnSpots = Nav.distribute(door.x, door.z, 6, 1.2)
                const sp = spawnSpots[Math.floor(Math.random() * spawnSpots.length)]
                const u = spawnUnit(done, b.team, sp.x, sp.z)
                u.waveEligible = b.team === "enemy"
                if (b.team === "player") {
                    if (b.rallyTarget && done === "goblin_worker") {
                        const node = (b.rallyTarget.alive !== false && b.rallyTarget.iron > 0) ? b.rallyTarget : nearestDeposit(u)
                        if (node) { u.order = "gather"; Gather.start(u, node) }
                    } else if (b.rally) {
                        const spots = Nav.distribute(b.rally.x, b.rally.z, 8, 1.4)
                        const d = spots[Math.floor(Math.random() * spots.length)]
                        u.order = "move"; u.moveTo(d)
                    }
                    unitsProduced++
                    flash(unitName(done) + " ready"); audio.play("produced")
                } else if (b.rally) {
                    const spots = Nav.distribute(b.rally.x, b.rally.z, 8, 1.4)
                    const rallyPoint = spots[Math.floor(Math.random() * spots.length)]
                    u.guardOrigin = {x: rallyPoint.x, z: rallyPoint.z}
                    u.moveTo(rallyPoint)
                }
                const key = b.team + "/" + done; producedCounts[key] = (producedCounts[key] || 0) + 1
                gameEvent("unitProduced", { unitType: done, team: b.team, tag: b.tag })
            }
        }
    }

    // enemy
    // Producer and wave target come from the mission (enemy.producer / enemy.target tags).
    function enemyProducer() {
        if (!mission || !mission.enemy) return null
        for (const tag of [mission.enemy.producer].concat(mission.enemy.backupProducers || [])) {
            const b = entityByTag(tag)
            if (b && b.alive && b.queue) return b
        }
        return null
    }
    function enemyTarget() { const b = mission && mission.enemy ? entityByTag(mission.enemy.target) : null; return b && b.alive ? b : null }
    readonly property var enemyWorld: ({
        get time() { return game.matchTime },
        get enemyUnits() { return game.units.filter(u => u.alive && u.team === "enemy" && !u.inWave && u.order !== "attack" && (game.mission.kind !== "campaign" || u.waveEligible)) },
        get garrisonDefenders() { return game.mission.kind === "campaign" ? game.units.filter(u => u.alive && u.team === "enemy" && !u.inWave && !u.waveEligible).length : 0 },
        get playerFortress() { return game.enemyTarget() },
        canProduce: (t) => { const p = game.enemyProducer(); return !!p && p.queue.items.length === 0 },
        produce: (t) => { game.enemyProducer().queue.items.push(t) },
        launchWave: (list, target) => {
            for (const u of list) { u.inWave = true; u.order = "attackMove"; u.primaryTarget = target; u.target = target; u.repathTimer = 0 }
            game.gameEvent("waveLaunched", { size: list.length, wave: game.enemyAI.wavesLaunched + 1 })
        }
    })
    property var enemyCfg: null
    function stepEnemy(dt) {
        if (!enemyAI || !enemyProducer()) return
        if (!enemyCfg) enemyCfg = Mission.enemyConfig(mission)
        EnemyAI.step(enemyAI, dt, enemyCfg, enemyWorld)
        // idle wave units that lost their target head for the wave target again
        const target = enemyTarget()
        for (const u of units) if (u.alive && u.team === "enemy" && u.inWave && !u.target && target) {
            u.order = "attackMove"; u.primaryTarget = target; u.target = target
        }
    }

    function endMatch(result) {
        if (phase !== "playing") return
        if (autotestM1) console.log("AUTOTEST-M1 endMatch(" + result + ") objectives=" + JSON.stringify(objectives.list.map(o => o.id + ":" + o.state)) + " fortressHp=" + (playerFortress ? playerFortress.hp : "-") + "\n" + new Error().stack.split("\n").slice(0, 4).join(" <- "))
        setSelection([])
        if (result === "victory") Objectives.resolveAtVictory(objectives, { entityByTag: entityByTag, unitsLost: unitsLost, buildingsLost: buildingsLost, timerScale: mission.difficultyValues.timerScale }, matchTime)
        refreshObjectives()
        const summary = Objectives.summary(objectives)
        const r = {
            missionId: currentMissionId, missionTitle: missionTitleText(), campaign: Campaign.isCampaignMission(currentMissionId),
            victory: result === "victory", time: matchTime, difficulty: difficulty,
            unitsProduced: unitsProduced, unitsLost: unitsLost, unitsKilled: unitsKilled,
            buildingsDestroyed: buildingsDestroyed, buildingsLost: buildingsLost, ironGathered: Math.floor(economy.gathered),
            optionalComplete: summary.optionalComplete, optionalTotal: summary.optionalTotal,
            outcomeText: result === "victory" ? mission.outcome.victory : mission.outcome.defeat,
            mission: mission, medal: "", previousBest: null, newlyUnlocked: [], survivalUnlocked: false
        }
        if (r.victory && progress.checkpoint && progress.checkpoint.missionId === currentMissionId) progress.checkpoint = null
        const rec = Campaign.recordResult(progress, currentMissionId, difficulty, r)
        r.firstClear = rec.firstClear; r.medal = rec.medal; r.previousBest = rec.previousBest; r.newlyUnlocked = rec.newlyUnlocked; r.survivalUnlocked = rec.survivalUnlocked
        delete r.mission
        lastResult = r
        saveProgress()
        gameEvent("missionEnded", { result: result, medal: r.medal })
        phase = result
        audio.play(result === "victory" ? "victory" : "defeat")
    }
    function missionTitleText() {
        const info = Campaign.info(currentMissionId)
        return info ? Loc.tr(info.titleKey) : (mission ? Loc.trOr(mission.title) : "")
    }

    Node {
        parent: world.buildingRoot
        readonly property var point: game.bannerPlacing ? game.bannerPreview
            : game.clanBanner && game.matchTime < game.clanBanner.until ? game.clanBanner : null
        visible: point !== null && game.phase === "playing"
        x: point ? point.x : 0
        z: point ? point.z : 0
        Model {
            source: "#Cylinder"; y: 0.035
            scale: Qt.vector3d(Clan.bannerRadius() / 50, 0.0004, Clan.bannerRadius() / 50)
            materials: PrincipledMaterial {
                baseColor: game.validBannerGround(game.bannerPreview) || !game.bannerPlacing ? "#e0b24a" : "#c9432e"
                opacity: 0.28; alphaMode: PrincipledMaterial.Blend; lighting: PrincipledMaterial.NoLighting
            }
        }
        Box3D { visible: !game.bannerPlacing; width: 0.12; height: 2.6; depth: 0.12; color: "#69482a" }
        Box3D { visible: !game.bannerPlacing; width: 1; height: 0.7; depth: 0.08; x: 0.55; y: 2.2; color: "#be4239"; showEdges: true }
    }

    // ---- 3D scene ----------------------------------------------------------------------------
    GameWorld {
        id: world; cameraSpeed: game.cameraSpeed; simulationTime: game.matchTime; hazards: game.mission ? game.mission.hazards || [] : []; missionId: game.mission ? game.mission.id : ""; assetBase: game.assetBase; anchors.fill: parent; mapSizeX: game.mapSize; mapSizeZ: game.mapSize; visible: game.phase !== "showcase"
        // rally flag of the selected producer building
        Node {
            id: rallyFlag
            readonly property var b: game.selectedProducer
            readonly property var rp: b ? (void b.rallyRev, b.rally) : null
            visible: rp !== null && game.phase === "playing"
            x: rp ? rp.x : 0
            z: rp ? rp.z : 0
            Box3D { width: 0.08; height: 2.2; depth: 0.08; color: "#3a2a1a"; showEdges: false }
            Box3D { width: 0.9; height: 0.55; depth: 0.05; x: 0.45; y: 1.6; color: "#e0b24a"; useToonShading: true; showEdges: true; edgeColor: "#7a5a2a" }
            Model {
                source: "#Cylinder"; y: 0.02
                scale: Qt.vector3d(0.016, 0.0006, 0.016)
                materials: PrincipledMaterial { baseColor: "#e0b24a"; opacity: 0.35; alphaMode: PrincipledMaterial.Blend; lighting: PrincipledMaterial.NoLighting }
                pickable: false
            }
        }
    }
    // tutorial world highlight: pulsing ring at the step's target entity
    Node {
        id: tutMarker
        parent: world.buildingRoot
        readonly property var t: game.tutorialTarget
        readonly property real size: t ? Math.max(t.footW || 2, t.footD || 2, 2) : 2
        visible: t !== null && game.phase === "playing"
        x: t ? t.x : 0; z: t ? t.z : 0
        Model {
            source: "#Cylinder"; y: 0.04
            property real pulse: 1
            NumberAnimation on pulse { from: 0.85; to: 1.25; duration: 900; loops: Animation.Infinite; easing.type: Easing.InOutSine; running: tutMarker.visible }
            scale: Qt.vector3d(0.02 * pulse * tutMarker.size, 0.0008, 0.02 * pulse * tutMarker.size)
            materials: PrincipledMaterial { baseColor: "#e0b24a"; opacity: 0.45; alphaMode: PrincipledMaterial.Blend; lighting: PrincipledMaterial.NoLighting }
            pickable: false
        }
    }
    AudioController { id: audio }
    GridPathfinder { id: pathfinder; diagonal: true }

    // ---- input -------------------------------------------------------------------------------
    OrbitInput3D {
        id: nav
        rig: world.rig
        view: world
        groundY: 0
        onCancelled: if (game.phase === "playing") game.issueOrder(mouse.rmbX, mouse.rmbY)
    }
    MouseArea {
        id: mouse
        anchors.fill: parent
        enabled: game.phase === "playing" || game.phase === "paused"
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        hoverEnabled: true
        cursorShape: game.attackMoveArmed ? Qt.CrossCursor : nav.cursorShape
        property bool boxing: false
        property real x0: 0
        property real y0: 0
        property real rmbX: 0
        property real rmbY: 0
        property bool touchPress: false
        // onDoubleClicked fires on the 2nd press; the following release must not call selectAt.
        property bool skipSelectRelease: false
        onPressed: (m) => {
            game.forceActiveFocus()
            touchPress = m.source === Qt.MouseEventSynthesizedByQt || m.source === Qt.MouseEventSynthesizedBySystem
            if (touchPress) game.touchMode = true
            if (game.bannerPlacing) {
                if (m.button === Qt.RightButton) game.toggleBanner()
                else if (m.button === Qt.LeftButton) game.bannerPreview = nav.groundAt(m.x, m.y)
                return
            }
            if (game.attackMoveArmed) {
                if (m.button === Qt.RightButton) { game.attackMoveArmed = false; return }
                if (m.button === Qt.LeftButton) {
                    const point = nav.groundAt(m.x, m.y)
                    const target = game.entityAtScreen(m.x, m.y)
                    if (target && target.team === "enemy") game.orderAttack(game.selectedPlayerUnits, target)
                    else if (point) game.orderAttackMove(game.selectedPlayerUnits, point)
                    game.attackMoveArmed = false; return
                }
            }
            if (m.button === Qt.RightButton) { rmbX = m.x; rmbY = m.y }
            if (nav.begin(m.x, m.y, m.button, m.modifiers) !== "") return
            if (m.button === Qt.LeftButton && game.phase === "playing") {
                boxing = true; x0 = m.x; y0 = m.y
                selBox.set(x0, y0, m.x, m.y); selBox.visible = false
            }
        }
        onCanceled: { boxing = false; selBox.visible = false; skipSelectRelease = false; nav.cancel() }
        onPositionChanged: (m) => {
            if (game.bannerPlacing) { game.bannerPreview = nav.groundAt(m.x, m.y); return }
            if (nav.move(m.x, m.y)) return
            if (boxing) {
                selBox.set(x0, y0, m.x, m.y)
                selBox.visible = Math.abs(m.x - x0) > 3 || Math.abs(m.y - y0) > 3
            } else if (!pressed && game.phase === "playing") {
                game.updateHover(m.x, m.y)
            }
        }
        onReleased: (m) => {
            if (game.bannerPlacing && m.button === Qt.LeftButton) { game.placeBanner(nav.groundAt(m.x, m.y)); return }
            nav.end()
            if (skipSelectRelease && m.button === Qt.LeftButton) {
                skipSelectRelease = false
                boxing = false
                selBox.visible = false
                return
            }
            if (!boxing) return
            boxing = false
            const additive = (m.modifiers & Qt.ShiftModifier) !== 0
            if (selBox.visible) game.selectInRect(x0, y0, m.x, m.y, additive)
            else if (touchPress) game.smartTap(m.x, m.y)
            else game.selectAt(m.x, m.y, additive)
            selBox.visible = false
        }
        onDoubleClicked: (m) => {
            if (m.button !== Qt.LeftButton || game.phase !== "playing" || touchPress) return
            if (selBox.visible) return
            const additive = (m.modifiers & Qt.ShiftModifier) !== 0
            if (game.selectTypeAt(m.x, m.y, additive)) {
                skipSelectRelease = true
                boxing = false
                selBox.visible = false
                return
            }
            nav.recenterAt(m.x, m.y)
        }
        onWheel: (w) => nav.wheel(w.angleDelta.y * game.zoomSensitivity, w.x, w.y)
    }
    // Two fingers: pan (translation) and zoom (scale). Grabs the points away from the MouseArea,
    // which then gets onCanceled and drops any box selection in progress.
    PinchHandler {
        id: pinch
        enabled: game.phase === "playing" || game.phase === "paused"
        target: null
        minimumPointCount: 2
        property real lastScale: 1
        property point lastT: Qt.point(0, 0)
        onActiveChanged: { lastScale = 1; lastT = Qt.point(0, 0); if (active) game.touchMode = true }
        onActiveScaleChanged: {
            if (!active) return
            const f = lastScale / activeScale               // fingers apart -> closer -> smaller distance
            if (f > 0.5 && f < 2) world.rig.zoomBy(Math.pow(f, game.zoomSensitivity))
            lastScale = activeScale
        }
        onActiveTranslationChanged: {
            if (!active) return
            const dx = activeTranslation.x - lastT.x, dy = activeTranslation.y - lastT.y
            lastT = activeTranslation
            const perPx = world.rig.worldPerPixel(game.height)
            world.rig.panBy(-dx * perPx, dy * perPx)
        }
    }

    Rectangle {
        id: selBox
        visible: false
        color: "#33e0b24a"; border.color: "#e0b24a"; border.width: 1
        function set(ax, ay, bx, by) { x = Math.min(ax, bx); y = Math.min(ay, by); width = Math.abs(bx - ax); height = Math.abs(by - ay) }
    }

    Keys.onPressed: (e) => {
        if (e.key === Qt.Key_Escape && bannerPlacing) { toggleBanner(); e.accepted = true; return }
        const rig = world.rig
        const action = Controls.actionFor(e.key, keyBindings)
        if (action) {
            if (phase === "playing" || phase === "paused") {
                if (action === "pause") phase = phase === "playing" ? "paused" : "playing"
                else if (phase === "playing") {
                    if (action === "up") rig.keyAway = 1
                    else if (action === "down") { if (e.modifiers & Qt.ShiftModifier) orderStop(selectedPlayerUnits); else rig.keyAway = -1 }
                    else if (action === "left") rig.keyRight = -1
                    else if (action === "right") rig.keyRight = 1
                    else if (action === "home") homeCamera()
                    else if (action === "attackMove" && !e.isAutoRepeat) armAttackMove()
                    else if (action === "stop") orderStop(selectedPlayerUnits)
                    else if (action === "ability") {
                        const types = selectedPlayerUnits.map(u => u.typeId).filter((id, index, all) => all.indexOf(id) === index)
                        for (const type of types) activateAbility(type)
                    }
                }
            }
            e.accepted = true; return
        }
        switch (e.key) {
        case Qt.Key_Up:    rig.keyAway = 1; break
        case Qt.Key_Down:  if (e.modifiers & Qt.ShiftModifier) { orderStop(selectedPlayerUnits) } else rig.keyAway = -1; break
        case Qt.Key_Left:  rig.keyRight = -1; break
        case Qt.Key_Right: rig.keyRight = 1; break
        case Qt.Key_Escape:
            if (attackMoveArmed) { attackMoveArmed = false; break }
            if (phase === "playing") { if (selection.length) setSelection([]); else phase = "paused" }
            else if (phase === "paused") phase = "playing"
            break
        case Qt.Key_F: hud.showFps = !hud.showFps; perf.visible = !perf.visible; break
        case Qt.Key_M: useModels = !useModels; break
        case Qt.Key_N:
            audio.soundOn = !audio.soundOn; if (!audio.soundOn) audio.stopMusic(); else if (phase === "playing") audio.startMusic(); flash(audio.soundOn ? "sound on" : "sound off"); break
        case Qt.Key_BracketLeft: simSpeed = Math.max(1, simSpeed / 2); flash("speed x" + simSpeed); break
        case Qt.Key_BracketRight: simSpeed = Math.min(8, simSpeed * 2); flash("speed x" + simSpeed); break
        case Qt.Key_F12: screenshot(); break
        default: return
        }
        e.accepted = true
    }
    Keys.onReleased: (e) => {
        const action = Controls.actionFor(e.key, keyBindings)
        if (action) {
            if (action === "up" || action === "down") world.rig.keyAway = 0
            if (action === "left" || action === "right") world.rig.keyRight = 0
            e.accepted = true; return
        }
        switch (e.key) {
        case Qt.Key_Up: case Qt.Key_Down: world.rig.keyAway = 0; break
        case Qt.Key_Left: case Qt.Key_Right: world.rig.keyRight = 0; break
        default: return
        }
        e.accepted = true
    }

    DialoguePanel {
        id: dialogue
        toggleButton: hud.dialogueLogItem
        onLineFinished: (key) => {
            game.gameEvent("dialogueCompleted", {id: key})
            if (game.progress.seenNarrative.indexOf(key) < 0) {
                game.progress.seenNarrative.push(key)
                game.saveProgress()
            }
        }
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 12; leftMargin: game.width >= 900 ? 188 : 12; bottomMargin: hud.bottomPanelHeight + (game.selection.length > 1 ? 68 : 24) }
        assetBase: game.assetBase
        textScale: game.uiTextScale
        visible: game.phase === "playing" && hasLines
    }

    readonly property point cameraMapPoint: Qt.point(world.rig.pivot.x, world.rig.pivot.z)
    function homeCamera() {
        world.rig.setDistance(30)
        const home = playerFortress && playerFortress.alive ? playerFortress : (selectedPlayerUnits[0] || null)
        const point = home ? Qt.vector3d(home.x, 0, home.z) : Qt.vector3d(mission.map.camera.x, 0, mission.map.camera.z)
        world.rig.focusOn(point)
    }
    function navigateMap(x, z) { world.rig.setPivot(Qt.vector3d(x * mapSize, 0, z * mapSize)) }

    // ---- overlays ----------------------------------------------------------------------------
    Hud {
        id: hud
        textScale: game.uiTextScale
        anchors.fill: parent
        visible: game.phase === "playing" || game.phase === "paused"
        game: game
        selection: game.selection
        iron: game.iron
        message: game.message
        fps: game.fps
        matchTime: game.matchTime
        enemyWave: game.enemyAI ? (void game.tick, game.enemyAI.wavesLaunched) : 0
        objective: game.objectiveText
        objectiveRows: game.objectiveRows
        title: game.missionTitleText()
        tutorialText: game.tutorialText
        tutorialHighlight: game.tutorialHighlight
        tutorialIndex: game.tutorialIndex
        tutorialTotal: game.tutorialTotal
        onDialogueLogRequested: { if (dialogue.visible) dialogue.dismiss(); else dialogue.openHistory() }
        onSkipTutorialRequested: game.skipTutorial()
        onProduceRequested: (b, t) => game.produce(b, t)
        onCancelProductionRequested: (b) => game.cancelProduction(b)
        touchMode: game.touchMode
        onPauseRequested: game.phase = "paused"
        onAbilityRequested: (typeId) => game.activateAbility(typeId)
        onStopRequested: game.orderStop(game.selectedPlayerUnits)
        onReturnIronRequested: game.orderReturn(game.selectedPlayerUnits, null)
        onDeselectRequested: game.setSelection([])
        onSelectArmyRequested: game.selectArmy()
        onSelectWorkersRequested: game.selectWorkers()
        onHomeRequested: if (game.mission) game.homeCamera()
    }

    Frontend {
        id: frontend
        anchors.fill: parent
        game: game
        progress: game.progress
        settings: game.settings
        lastResult: game.lastResult
        onStartMissionRequested: (id, diff) => game.startMission(id, diff)
        onResumeRequested: game.phase = "playing"
        onCheckpointResumeRequested: game.restoreCheckpoint()
        onRestartRequested: game.restartMatch()
        onQuitToMenuRequested: game.quitToMenu()
        onShowcaseRequested: game.phase = "showcase"
        onExitRequested: Qt.quit()
        onSettingsEdited: { game.applySettings(); game.saveSettings() }
        onResetProgressRequested: game.resetProgress()
    }

    AssetShowcase {
        id: showcase
        onIconCaptureFinished: Qt.quit()
        anchors.fill: parent
        visible: game.phase === "showcase"
        assetBase: game.assetBase
        useModels: game.useModels
        focus: visible
        onCloseRequested: { game.phase = "title"; frontend.screen = "menu" }
    }

    Rectangle {
        visible: game.notice !== ""; z: 1000
        anchors { horizontalCenter: parent.horizontalCenter; top: parent.top; topMargin: 44 }
        width: Math.min(game.width - 32, 760); height: saveNotice.implicitHeight + 22
        radius: 5; color: "#f0222529"; border.color: "#e0b24a"
        Text { id: saveNotice; anchors { left: parent.left; right: parent.right; top: parent.top; margins: 11; rightMargin: 42 } text: game.notice; wrapMode: Text.WordWrap; color: "#f2e2c4"; font.pixelSize: 14 }
        Text { anchors { right: parent.right; top: parent.top; margins: 10 } text: "×"; color: "#e0b24a"; font.pixelSize: 20
            MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: game.notice = "" }
        }
    }

    PerfHud {
        id: perf
        visible: false
        view3D: world
        anchors { right: parent.right; top: parent.top; margins: 10; topMargin: 48 }
    }

    Timer {
        running: Qt.application.arguments.indexOf("--autotest-m3") >= 0
        interval: 1000; repeat: true
        property int stage: 0
        readonly property var scenarios: [["rush","story"],["rush","warrior"],["survivors","warrior"],
            ["overlap","warrior"],["lost_foundry","warrior"],["lost_fortress","warrior"],["defense","warrior"],["rush","warchief"]]
        onTriggered: {
            try {
                if (stage >= scenarios.length) {
                    console.log("M3-ACCEPTANCE DONE: rush, survivors, overlapping waves, protected buildings and defense")
                    game.screenshot("m3-counterattack-victory");stop()
                    if (Qt.platform.os !== "wasm") quitTimer.start()
                    return
                }
                console.log("M3-ACCEPTANCE",CampaignSmoke.runFoundry(game,scenarios[stage][0],scenarios[stage][1]));stage++
            } catch(error) { console.error("M3-ACCEPTANCE FAILED",error);stop();Qt.exit(1) }
        }
    }

    // Integration acceptance: real movement, auto combat, escort references and resume.
    Timer {
        running: Qt.application.arguments.indexOf("--autotest-tactics") >= 0
        interval: 200; repeat: true
        property int stage: 0
        property real stageAt: -1
        property double deadline: Date.now() + 60000
        function check(value, message) { if (!value) throw new Error(message) }
        onTriggered: {
            try {
                check(Date.now() < deadline, "integration scenario timed out")
                if (stageAt < 0) stageAt = game.matchTime
                if (game.matchTime - stageAt < 2) return
                stageAt = game.matchTime
                const captain = game.entityByTag("rukhar")
                console.log("TACTICS-STEP", stage, "time", game.matchTime.toFixed(2), "captain", captain.x.toFixed(2), captain.z.toFixed(2), captain.order)
                if (stage === 0) {
                    dialogue.dismiss()
                    // Isolate the test lane from authored patrols; production/AI remain live.
                    for (const enemy of game.units.filter(u => u.team === "enemy")) game.dealDamage(null, enemy, enemy.hp + 1)
                    game.orderMove([captain], {x:24,z:47})
                } else if (stage === 1) {
                    check(captain.order === "idle", "arrival left soldier in move order")
                    game.spawnUnit("orc_warrior","enemy",24,46.5,{tag:"tactics_contact",hpMultiplier:.1})
                } else if (stage === 2) {
                    const contact=game.entityByTag("tactics_contact")
                    check(!contact || !contact.alive,"adjacent enemy did not trigger automatic combat")
                    const worker=game.entityByTag("w1")
                    game.orderEscort([captain],worker)
                    game.orderMove([worker],{x:18,z:43})
                    check(game.saveCheckpoint("tactics-test"),"escort checkpoint save failed")
                    check(game.restoreCheckpoint(),"escort checkpoint restore failed")
                    check(game.entityByTag("rukhar").escortTarget===game.entityByTag("w1"),"escort reference lost on restore")
                } else if (stage === 3) {
                    check(captain.order === "escort","escort order lost")
                    check(Combat.dist(captain,game.entityByTag("w1"))<7,"escort did not follow worker")
                    game.setSelection([captain]); game.screenshot("tactics-escort")
                    game.spawnUnit("orc_warrior","enemy",23,43,{tag:"tactics_interceptor",hpMultiplier:.1})
                    game.orderAttackMove([captain],{x:28,z:45})
                } else if (stage === 5) {
                    const interceptor=game.entityByTag("tactics_interceptor")
                    check(!interceptor || !interceptor.alive,"attack-move ignored interceptor")
                    check(Combat.dist(captain,{x:28,z:45})<2,"attack-move did not resume route")
                    game.screenshot("tactics-attack-move")
                    console.log("TACTICS-ACCEPTANCE OK: arrival, automatic combat, escort, checkpoint, attack-move")
                    stop(); if (Qt.platform.os !== "wasm") quitTimer.start()
                }
                stage++
            } catch (error) { console.error("TACTICS-ACCEPTANCE FAILED",error); stop(); Qt.exit(1) }
        }
    }

    // Opt-in marketing capture: real mission state and ordinary player orders only.
    // Writes sequential frames in the working directory, never the player's save.
    Timer {
        id: steamCapture
        running: Qt.application.arguments.indexOf("--steam-capture") >= 0
        interval: frame < 0 ? 2000 : 67; repeat: true
        property int frame: -1
        property bool pending: false
        function army() { return game.units.filter(u => u.alive && u.team === "player" && u.typeId !== "goblin_worker") }
        onTriggered: {
            if (pending) return
            if (frame < 0) { frame = 0; return }
            if (frame === 0) {
                world.rig.applyState({px: 20, py: 0, pz: 46, yaw: 0, pitch: 52, distance: 23})
                game.setSelection([game.entityByTag("rukhar")])
                const mine = game.buildings.find(b => b.typeId === "iron_deposit" && b.x === 6)
                game.orderGather(game.units.filter(u => u.team === "player" && u.typeId === "goblin_worker"), mine)
                game.produce(game.entityByTag("player_foundry"), "orc_warrior")
                game.produce(game.entityByTag("player_foundry"), "orc_archer")
            }
            if (frame === 75) {
                dialogue.advance()
                game.setSelection(army())
                game.orderAttack(army(), game.entityByTag("warden"))
                world.rig.setPivot(Qt.vector3d(20, 0, 42))
            }
            if (frame === 180) game.activateAbility("orc_archer")
            if (frame === 300) {
                game.setSelection(army())
                world.rig.setPivot(Qt.vector3d(19, 0, 42))
                console.log("STEAM-CAPTURE rescue", game.entityByTag("matriarch").team)
            }
            if (frame === 375 && dialogue.hasLines) dialogue.advance()
            if (frame === 435) {
                dialogue.dismiss()
                game.setSelection(army())
                game.orderAttack(army(), game.entityByTag("outer_gate"))
                world.rig.applyState({px: 29, py: 0, pz: 37, yaw: 0, pitch: 52, distance: 23})
            }
            if (frame === 525) game.activateAbility("ironhide_ogre")
            if (frame >= 600) { stop(); console.log("STEAM-CAPTURE DONE", frame, "frames"); quitTimer.start(); return }
            if (frame % 75 === 0) console.log("STEAM-TIMING", frame, game.matchTime.toFixed(3))
            const file = "steam-frame-" + String(frame).padStart(5, "0") + ".jpg"
            pending = true
            game.grabToImage(function(result) {
                if (!result.saveToFile(file)) { console.error("STEAM-CAPTURE FAILED", file); Qt.exit(1); return }
                steamCapture.frame++; steamCapture.pending = false
            }, Qt.size(1280, 720))
        }
    }

    // ---- screenshots & scripted self-test ----------------------------------------------------
    property int shotIndex: 0
    function screenshot(name) {
        const file = (name || ("ironfang-shot-" + (++shotIndex))) + ".png"
        game.grabToImage(function(result) { console.log("SCREENSHOT", file, result.saveToFile(file) ? "saved" : "FAILED") })
    }

    Timer {
        running: Qt.application.arguments.indexOf("--refine-shots") >= 0
        interval: 1800; repeat: true
        property int stage: 0
        onTriggered: {
            if (stage === 0) { startMission("m1_embers", "warrior"); setSelection([entityByTag("rukhar")]) }
            else if (stage === 1) screenshot("refine-character")
            else if (stage === 2) {
                dialogue.dismiss()
                setSelection(units.filter(u => u.team === "player"))
            } else if (stage === 3) screenshot("refine-group")
            else if (stage === 4) {
                setProductionEnabled("player_foundry", true)
                economy.iron = 500; iron = 500
                setSelection([entityByTag("player_foundry")])
                world.rig.setPivot(Qt.vector3d(32, 0, 23))
                produce(entityByTag("player_foundry"), "orc_warrior")
                produce(entityByTag("player_foundry"), "orc_archer")
            } else if (stage === 5) screenshot("refine-production")
            else if (stage === 6) world.rig.setDistance(999)
            else if (stage === 7) { screenshot("refine-camera-limit"); quitTimer.start(); stop() }
            stage++
        }
    }

    Timer {
        running: Qt.application.arguments.indexOf("--checkpoint-save") >= 0 || Qt.application.arguments.indexOf("--checkpoint-load") >= 0
        interval: 1800; repeat: false
        onTriggered: {
            try {
                if (Qt.application.arguments.indexOf("--checkpoint-save") >= 0) console.log("CHECKPOINT-SAVE", CampaignSmoke.run(game, 6, true, (x,z) => Nav.isBlocked(x,z), true))
                else {
                    const captain = entityByTag("rukhar")
                    if (!captain || captain.experience !== 4 || iron !== 321 || entityByTag("outer_gate").alive || entityByTag("forward_base").team !== "player") throw new Error("restored battle values differ")
                    console.log("CHECKPOINT-LOAD OK: resources, veterancy, gate and ownership survived process restart")
                    screenshot("checkpoint-resumed")
                }
                quitTimer.start()
            } catch (error) { console.error("CHECKPOINT-PERSISTENCE FAILED", error); Qt.exit(1) }
        }
    }
    Timer {
        running: Qt.application.arguments.indexOf("--benchmark40") >= 0 && game.phase === "playing"
        interval: 2000; repeat: true
        property int stage: 0
        onTriggered: {
            if (stage === 0) {
                game.enemyAI = null
                dialogue.dismiss()
                for (const unit of units) unit.team = "player"
                for (const building of buildings) {
                    if (building.team === "enemy") building.team = "neutral"
                    if (building.typeId === "gate") building.alive = false
                }
                rebuildNavigation()
                const count = 40 - units.filter(u => u.alive).length
                const spots = Nav.distribute(20, 44, count, 1.8)
                for (const p of spots) spawnUnit("orc_warrior", "player", p.x, p.z)
                orderMove(units.filter(u => u.team === "player"), {x: 43, z: 25})
                world.rig.applyState({px: 30, py: 0, pz: 36, yaw: 0, pitch: 52, distance: 40})
            } else if (stage === 4) {
                console.log("BENCHMARK40 units=" + units.filter(u => u.alive).length + " fps=" + fps.toFixed(0) + " simStepMs=" + stepMs.toFixed(2))
                screenshot("benchmark40"); stop()
                if (Qt.platform.os !== "wasm") quitTimer.start()
            }
            stage++
        }
    }

    Timer {
        id: campaignSmokeTimer
        running: Qt.application.arguments.indexOf("--autotest-campaign") >= 0
        interval: 900; repeat: true
        property int stage: 0
        onTriggered: {
            try {
                const number = 4 + Math.floor(stage / 2)
                console.log("CAMPAIGN-ACCEPTANCE", CampaignSmoke.run(game, number, stage % 2 === 1, (x,z) => Nav.isBlocked(x,z)))
                if (++stage === 8) {
                    if (!Campaign.campaignComplete(progress)) throw new Error("campaign completion was not recorded")
                    if (frontend.screen !== "epilogue") throw new Error("final victory did not open epilogue")
                    console.log("CAMPAIGN-ACCEPTANCE DONE: four victories, four defeats, complete campaign, epilogue")
                    stop(); campaignSmokeFinish.start()
                }
            } catch (error) { console.error("CAMPAIGN-ACCEPTANCE FAILED", error); stop(); Qt.exit(1) }
        }
    }
    Timer {
        id: campaignSmokeFinish; interval: 1000
        onTriggered: { game.screenshot("campaign-epilogue"); if (Qt.platform.os !== "wasm") quitTimer.start() }
    }

    readonly property bool autotest: Qt.application.arguments.indexOf("--autotest") >= 0
    property int autoStep: 0
    Timer {
        // Scenario: gather, produce, fight, force a victory - at 8x speed so a whole match
        // shape runs in ~40 s. Logs AUTOTEST lines; used on desktop and in the browser.
        running: game.autotest && game.phase === "playing"
        interval: 1500; repeat: true
        onTriggered: {
            const s = game.autoStep++
            const log = (m) => console.log("AUTOTEST[" + s + "] t=" + matchTime.toFixed(0) + "s", m,
                                           "| iron " + Math.floor(iron) + " units " + units.filter(u => u.alive && u.team === "player").length
                                           + "/" + units.filter(u => u.alive && u.team === "enemy").length
                                           + " fps " + fps.toFixed(0) + " step " + stepMs.toFixed(2) + "ms")
            const workers = units.filter(u => u.alive && u.team === "player" && u.typeId === "goblin_worker")
            switch (s) {
            case 0: log("match started, difficulty " + difficulty + ", buildings " + buildings.length); break
            case 1: { const dep = nearestDeposit(workers[0]); orderGather(workers, dep, null); log("workers -> deposit at " + dep.x + "," + dep.z); break }
            case 2: simSpeed = 8; log("speed x8"); break
            case 4: log("gathered so far " + Math.floor(economy.gathered)); screenshot("autotest-gather"); break
            case 5: { for (let i = 0; i < 3; ++i) produce(playerFoundry, "orc_warrior"); log("queued warriors: " + (playerFoundry.queue ? playerFoundry.queue.items.length : -1))
                      setRally(playerFortress, nearestDeposit(workers[0]), null); produce(playerFortress, "goblin_worker"); log("fortress rally -> deposit, worker queued"); break }
            case 9: { const gathering = units.filter(u => u.alive && u.team === "player" && u.typeId === "goblin_worker" && u.gatherState !== "idle").length
                      log("workers gathering: " + gathering + "/" + units.filter(u => u.alive && u.team === "player" && u.typeId === "goblin_worker").length + " (new worker should auto-gather)"); break }
            case 8: log("production check, foundry queue " + queueLength(playerFoundry)); break
            case 12: { log("enemy AI state " + enemyAI.state + " waves " + enemyAI.wavesLaunched + " enemy iron " + Math.floor(enemyAI.economy.iron)); break }
            case 16: { const army = units.filter(u => u.alive && u.team === "player" && u.typeId !== "goblin_worker")
                       enemyFortress.hp = 60; orderAttack(army, enemyFortress); log("army of " + army.length + " sent at the (weakened) enemy fortress"); break }
            case 20: screenshot("autotest-siege"); log("siege in progress, fortress hp " + Math.ceil(enemyFortress.hp)); break
            case 26: log("phase=" + phase + " waves=" + enemyAI.wavesLaunched + " lost=" + unitsLost + " killed=" + unitsKilled); break
            case 27: if (phase !== "victory") { enemyFortress.hp = 1; dealDamage(null, enemyFortress, 5); log("forced fortress destruction -> phase " + phase) } break
            case 28: log("restart test"); restartMatch(); break
            case 29: log("after restart: phase=" + phase + " units=" + units.length + " buildings=" + buildings.length + " iron=" + iron); break
            case 30: log("DONE"); if (Qt.platform.os !== "wasm") Qt.quit(); break
            }
        }
    }
    // --autotest-m1: drives Mission 1 through its whole objective chain at 8x and reports the
    // results record (integration smoke test: new campaign -> Mission 1 -> results -> Mission 2 unlocked).
    readonly property bool autotestM1: Qt.application.arguments.indexOf("--autotest-m1") >= 0
    readonly property bool autotestClan: autotestM1 && Qt.application.arguments.includes("--autotest-clan")
    property bool clanTestReplay: false
    property string m1Stage: "start"
    Timer {
        running: game.autotestM1 && game.phase === "playing"
        interval: 125; // one simulated second at the test’s 8x speed
        repeat: true
        onTriggered: {
            const log = (m) => console.log("AUTOTEST-M1[" + m1Stage + "] t=" + matchTime.toFixed(0) + "s " + m + " | iron " + Math.floor(iron)
                                           + " objectives " + JSON.stringify(objectiveRows.map(o => o.id + ":" + o.state)) + " tutorial " + (tutorial && Tutorial.current(tutorial) ? Tutorial.current(tutorial).id : "done"))
            const mine = units.filter(u => u.alive && u.team === "player")
            const workers = mine.filter(u => u.typeId === "goblin_worker"), army = mine.filter(u => u.typeId !== "goblin_worker")
            const obj = (id) => Objectives.get(objectives, id)
            switch (m1Stage) {
            case "start":
                setSelection([entityByTag("rukhar")]); world.rig.panBy(6, 0)
                orderMove(mine, { x: 30, z: 27 }); simSpeed = 8; log("warband marches to the outpost"); m1Stage = "walk"; break
            case "walk":
                if (obj("locate").state === "complete") { orderGather(workers, entityByTag("deposit_near"), null); log("outpost found, workers gather"); m1Stage = "gather" } break
            case "gather":
                if (obj("gather") && obj("gather").state === "complete") { log("foundry relit (productionEnabled=" + playerFoundry.productionEnabled + ")"); m1Stage = "produce" } break
            case "produce":
                if (iron >= 80 && playerFoundry.queue.items.length + producedWarriors() < 2) { produce(playerFoundry, "orc_warrior"); log("warrior queued") }
                if (obj("scouts") && obj("scouts").state === "active") { orderAttack(army, nearestEnemy(playerFortress)); orderMove(workers, { x: 8, z: 44 }); log("scouts arrived, army engages, workers retreat"); m1Stage = "fight" } break
            case "fight": {
                const foe = nearestEnemy(playerFortress)
                if (foe) { for (const u of army) if (!u.target) orderAttack([u], foe) }
                if (matchTime % 20 < 1) log("fighting, enemies " + units.filter(u => u.alive && u.team === "enemy").length); break }
            }
        }
        function producedWarriors() { return game.producedCounts["player/orc_warrior"] || 0 }
        function nearestEnemy(from) { let best = null, d = 1e9; for (const u of game.units) if (u.alive && u.team === "enemy") { const dd = Combat.dist(u, from); if (dd < d) { d = dd; best = u } } return best }
    }
    Timer {
        running: game.autotestM1 && (game.phase === "victory" || game.phase === "defeat")
        interval: 1500; repeat: false
        onTriggered: {
            const r = game.lastResult
            console.log("AUTOTEST-M1 RESULT " + game.phase + " medal=" + r.medal + " time=" + r.time.toFixed(0) + " optional=" + r.optionalComplete + "/" + r.optionalTotal
                        + " unlocked=" + JSON.stringify(r.newlyUnlocked) + " m2_unlocked=" + Campaign.isUnlocked(game.progress, "m2_stolen_mine")
                        + " tutorialCompleted=" + game.progress.tutorial.completed + " saved=" + (storage.read("progress") !== null))
            game.screenshot("autotest-m1-results")
            if (autotestClan) {
                try {
                    checkClan(r.victory, "mission one did not win")
                    if (!clanTestReplay) {
                        checkClan(r.firstClear && Clan.available(progress.campaign) === 100, "missing first-clear XP")
                        frontend.openUpgrades()
                        checkClan(editClan("deep_pockets"), "first upgrade purchase")
                        startMission("m2_stolen_mine", "story")
                        const worker = units.find(u => u.typeId === "goblin_worker" && u.team === "player")
                        checkClan(worker.stats.carry === 12.5, "purchased effect missing on mission two")
                        checkClan(saveCheckpoint("clan-test"), "saving mission two")
                        loadSaves()
                        checkClan(restoreCheckpoint(), "reloading mission two")
                        checkClan(units.find(u => u.typeId === "goblin_worker" && u.team === "player").stats.carry === 12.5, "reload stacked capacity")
                        endMatch("defeat")
                        frontend.openUpgrades()
                        checkClan(editClan("") && Clan.available(progress.campaign) === 100, "post-defeat respec")
                        restartMatch()
                        checkClan(currentMissionId === "m2_stolen_mine" && !clanBuild.length, "retry did not use the respec")
                        clanTestReplay = true
                        m1Stage = "start"
                        startMission("m1_embers", Balance.defaultDifficulty)
                        return
                    }
                    checkClan(!r.firstClear && Clan.available(progress.campaign) === 100, "replay duplicated XP")
                    testClanEffects()
                    console.log("CLAN-ACCEPTANCE PASSED")
                    quitTimer.start()
                    return
                } catch (error) {
                    console.error("CLAN-ACCEPTANCE FAILED", error)
                    Qt.exit(1)
                    return
                }
            }
            if (Qt.platform.os !== "wasm") Qt.callLater(function() { quitTimer.start() })
        }
    }
    function checkClan(condition, detail) {
        if (!condition) throw new Error(detail)
    }

    function testClanEffects() {
        // Exercise the battle handlers with each of the two valid seven-upgrade builds.
        for (const m of Campaign.missions()) progress.campaign.completed[m.id] = true
        progress.campaign.upgrades = ["deep_pockets", "trail_runners", "scrap_pickers", "war_chest",
                                      "iron_shields", "hold_the_line", "rally_banner"]
        startMission("m2_stolen_mine", "story")
        const worker = units.find(u => u.team === "player" && u.typeId === "goblin_worker")
        const warrior = units.find(u => Clan.warrior(u))
        const enemy = spawnUnit("orc_warrior", "enemy", warrior.x, warrior.z + 2)
        const full = worker.stats.carry
        checkClan(full === 12.5, "Deep Pockets capacity")
        const normalSpeed = worker.movementSpeed
        worker.carried = full
        checkClan(Math.abs(worker.movementSpeed / normalSpeed - 1.2) < 0.0001, "Trail Runners loaded speed")
        worker.carried = 0
        checkClan(worker.movementSpeed === normalSpeed, "Trail Runners unloading")

        const before = economy.iron
        deliverIron(worker, full - 1)
        for (let n = 0; n < 4; ++n) deliverIron(worker, full)
        checkClan(clanDeliveries === 4 && economy.iron - before === full * 5 - 1, "War Chest partial and four full loads")
        deliverIron(worker, full)
        checkClan(clanDeliveries === 0 && economy.iron - before === full * 6 - 1 + 40, "War Chest fifth full load")

        warrior.heading = 0
        const originHp = warrior.hp
        dealDamage(enemy, warrior, 10)
        checkClan(Math.abs(originHp - warrior.hp - 8.5) < 0.001, "Iron Shields frontal damage")
        warrior.heading = 180
        dealDamage(enemy, warrior, 10)
        checkClan(Math.abs(originHp - warrior.hp - 18.5) < 0.001, "Iron Shields rear damage")
        warrior.clanStill = 2.1
        dealDamage(enemy, warrior, 10)
        checkClan(Math.abs(originHp - warrior.hp - 27) < 0.001 && warrior.clanShieldCue, "Hold the Line reduction and cue")

        dealDamage(warrior, enemy, 1000)
        dealDamage(warrior, enemy, 1000)
        const scrap = buildings.filter(b => b.typeId === "iron_scrap")
        checkClan(scrap.length === 1 && scrap[0].iron === 1, "Scrap Pickers eligible drop once")
        worker.carried = 0
        worker.gatherNode = scrap[0]
        worker.gatherState = "gathering"
        Gather.step(worker, worker.stats.gatherTime, gatherCtx)
        checkClan(worker.carried === 1 && scrap[0].iron === 0, "Scrap Pickers gathering")

        toggleBanner()
        checkClan(!placeBanner(null) && bannerPlacing && !clanBanner, "banner invalid ground used charge")
        toggleBanner()
        checkClan(!bannerPlacing && !clanBanner, "banner cancel used charge")
        toggleBanner()
        const point = {x: warrior.x, z: warrior.z}
        checkClan(placeBanner(point) && !!clanBanner, "banner valid placement")
        warrior.cooldown = 2
        stepCombat(0.1)
        checkClan(Math.abs(warrior.cooldown - 1.875) < 0.0001, "Rally Banner attack speed")
        checkClan(saveCheckpoint("clan-test") && restoreCheckpoint(), "clan checkpoint round trip")
        checkClan(clanBanner && Math.abs(clanBanner.until - matchTime - 12) < 0.001 &&
                  buildings.some(b => b.typeId === "iron_scrap" && b.iron === 0), "checkpoint banner duration and scrap")
        toggleBanner()
        checkClan(!bannerPlacing, "checkpoint replenished the spent banner charge")

        progress.campaign.upgrades = ["iron_shields", "breakthrough"]
        startMission("m2_stolen_mine", "story")
        const charger = units.find(u => Clan.warrior(u))
        const foe = spawnUnit("orc_warrior", "enemy", charger.x, charger.z + 2)
        breakthrough(charger, foe)
        checkClan(foe.staggerUntil === 0, "Breakthrough armed at spawn")
        charger.clanAdvance = Clan.warriorLength() * Balance.clan.advanceLengths
        foe.staggerImmune = true
        breakthrough(charger, foe)
        checkClan(foe.staggerUntil === 0, "Breakthrough staggered an immune unit")
        foe.staggerImmune = false
        breakthrough(charger, foe)
        checkClan(foe.staggerUntil === matchTime + 0.75 && charger.clanAdvance === 0 &&
                  charger.breakthroughReadyAt === matchTime + 8, "Breakthrough effect and reset")
        startMission("classic_siege", "story")
        checkClan(clanBuild.length === 0, "campaign build leaked into skirmish")
    }

    Timer {   // the autotest timer stops when the match ends (phase != playing); finish from here
        running: game.autotest && (game.phase === "victory" || game.phase === "defeat") && game.autoStep < 28
        interval: 1500; repeat: false
        onTriggered: { console.log("AUTOTEST end phase=" + game.phase + " at t=" + game.matchTime.toFixed(0)); game.autoStep = 28; game.restartMatch() }
    }
}
