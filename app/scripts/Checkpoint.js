// Versioned battle snapshots. Serialize values and stable entity ids, never QML objects.
.pragma library
.import "../config/balance.js" as Balance
.import "Clan.js" as Clan
var VERSION = 2
var UNIT_FIELDS = ["entityId", "typeId", "tag", "nameKey", "visualScale", "team", "x", "z", "heading", "hp", "maxHp", "alive", "stats", "experience", "abilityCooldown", "abilityActive", "vx", "vz", "path", "pathIndex", "blockedTicks", "order", "orderPoint", "cooldown", "repathTimer", "guardOrigin", "returning", "blockedFor", "patrolIndex", "patrolTimer", "chaseOrigin", "autoAcquired", "waveEligible", "inWave", "carried", "gatherState", "gatherTimer", "gatherArrived", "prevGatherState", "clanStill", "clanAdvance", "breakthroughReadyAt", "staggerUntil", "staggerImmune"]
var BUILDING_FIELDS = ["entityId", "typeId", "tag", "team", "x", "z", "hp", "maxHp", "alive", "iron", "queue", "rally", "productionEnabled", "cooldown"]
var COUNTER_FIELDS = ["unitsLost", "unitsKilled", "unitsProduced", "buildingsLost", "buildingsDestroyed", "producedCounts", "nextEntityId", "_wavesCompleted"]
var OBJECTIVE_FIELDS = ["id", "state", "current", "target", "activatedAt", "completedAt", "failedAt"]
var TRIGGER_FIELDS = ["id", "count", "done", "was", "firedAt", "pendingAt", "pendingEvent"]
function clone(value) { return value === undefined ? null : JSON.parse(JSON.stringify(value)) }
function fields(object, names) {
    const out = {}
    for (const name of names) if (object[name] !== undefined) out[name] = clone(object[name])
    return out
}
function id(entity) { return entity ? entity.entityId : null }
// Scrap did not exist in older version-2 snapshots. Keep their mission signature stable.
function legacyBuildings() {
    const buildings = Object.assign({}, Balance.buildings)
    delete buildings.iron_scrap
    return buildings
}
function signature(definition) {
    const text = JSON.stringify([VERSION, definition, Balance.units, legacyBuildings(), Balance.abilities, Balance.veterancy, Balance.match, Balance.enemy, Balance.difficulty])
    let hash = 2166136261
    for (let i = 0; i < text.length; ++i) { hash ^= text.charCodeAt(i); hash = Math.imul(hash, 16777619) }
    return (hash >>> 0).toString(16)
}
function capture(game, checkpointId, camera, dialogue) {
    return {
        version: VERSION, signature: signature(game.missionDef), id: checkpointId,
        missionId: game.currentMissionId, difficulty: game.difficulty, savedAt: new Date().toISOString(),
        clan: clone(game.clanSnapshot),
        time: game.matchTime, economy: clone(game.economy), enemyAI: clone(game.enemyAI),
        counters: fields(game, COUNTER_FIELDS),
        objectives: game.objectives.list.map(o => fields(o, OBJECTIVE_FIELDS)),
        triggers: {time: game.triggers.time, fired: clone(game.triggers.fired), list: game.triggers.triggers.map(t => fields(t, TRIGGER_FIELDS))},
        units: game.units.filter(u => u.alive).map(u => Object.assign(fields(u, UNIT_FIELDS), {targetId: id(u.target), primaryTargetId: id(u.primaryTarget), escortTargetId: id(u.escortTarget), gatherNodeId: id(u.gatherNode)})),
        buildings: game.buildings.map(b => Object.assign(fields(b, BUILDING_FIELDS), {rallyTargetId: id(b.rallyTarget)})),
        projectiles: game.projectiles.filter(p => !p.done).map(p => ({x: p.x, z: p.z, y_: p.y_, damage: p.damage, speed: p.speed, aim: {x: p.aim.x, y: p.aim.y, z: p.aim.z}, targetId: id(p.target), shooterId: id(p.shooter)})),
        tutorial: clone(game.tutorial), camera: clone(camera), dialogue: clone(dialogue)
    }
}
function validate(snapshot, definition) {
    if (!snapshot || snapshot.version !== VERSION || snapshot.missionId !== definition.id || snapshot.signature !== signature(definition)) return false
    if (["story", "warrior", "warchief"].indexOf(snapshot.difficulty) < 0 || !isFinite(snapshot.time) || snapshot.time < 0) return false
    if (!snapshot.economy || !isFinite(snapshot.economy.iron) || snapshot.economy.iron < 0) return false
    if (snapshot.clan != null) {
        const state = snapshot.clan
        if (!Array.isArray(state.build) || new Set(state.build).size !== state.build.length ||
                !state.build.every((upgrade, i) => Clan.unlocked(state.build.slice(0, i), upgrade))) return false
        if (!Number.isInteger(state.deliveries) || state.deliveries < 0 || state.deliveries >= Balance.clan.deliveries) return false
        const banner = state.banner
        if (banner != null && (!state.build.includes("rally_banner") ||
                !Number.isFinite(banner.x) || !Number.isFinite(banner.z) || !Number.isFinite(banner.until) ||
                banner.x < 0 || banner.x > definition.map.size || banner.z < 0 || banner.z > definition.map.size)) return false
    }
    if (!Array.isArray(snapshot.units) || !Array.isArray(snapshot.buildings) || !Array.isArray(snapshot.objectives) || !snapshot.triggers || !Array.isArray(snapshot.triggers.list) || !Array.isArray(snapshot.projectiles)) return false
    const expectedObjectives = (definition.objectives || []).map(o => o.id).sort()
    const savedObjectives = snapshot.objectives.map(o => o.id).sort()
    if (JSON.stringify(expectedObjectives) !== JSON.stringify(savedObjectives)) return false
    const expectedTriggers = (definition.triggers || []).map((t,i) => t.id || "trigger_" + i).sort()
    if (JSON.stringify(expectedTriggers) !== JSON.stringify(snapshot.triggers.list.map(t => t.id).sort())) return false
    for (const o of snapshot.objectives) if (["hidden", "active", "complete", "failed"].indexOf(o.state) < 0 || !isFinite(o.current) || !isFinite(o.target)) return false
    if (!isFinite(snapshot.triggers.time)) return false
    if (!snapshot.dialogue || !Array.isArray(snapshot.dialogue.pending) || !Array.isArray(snapshot.dialogue.history) || !isFinite(snapshot.dialogue.index)) return false
    if (definition.enemy) {
        const ai = snapshot.enemyAI
        if (!ai || !ai.economy || !isFinite(ai.economy.iron) || !Array.isArray(ai.log)) return false
        for (const key of ["incomePerSecond", "nextWaveAt", "waveInterval", "waveGrowth", "wavesLaunched", "productionIndex", "lastProduceAttempt"]) if (!isFinite(ai[key])) return false
    }
    const ids = {}
    for (const e of snapshot.units.concat(snapshot.buildings)) {
        if (!isFinite(e.entityId) || ids[e.entityId] || !isFinite(e.x) || !isFinite(e.z) || e.x < 0 || e.z < 0 || e.x > definition.map.size || e.z > definition.map.size) return false
        if (!isFinite(e.hp) || !isFinite(e.maxHp) || e.hp < 0 || e.maxHp < 0 || e.hp > e.maxHp || ["player", "enemy", "neutral"].indexOf(e.team) < 0) return false
        if (!Balance.units[e.typeId] && !Balance.buildings[e.typeId]) return false
        if (Balance.units[e.typeId] && (!e.stats || !isFinite(e.stats.hp) || !isFinite(e.stats.speed) || !isFinite(e.stats.damage) || !Array.isArray(e.path))) return false
        if (typeof e.alive !== "boolean") return false
        ids[e.entityId] = true
    }
    if (!snapshot.counters || !isFinite(snapshot.counters.nextEntityId) || !snapshot.camera) return false
    for (const key of ["px", "py", "pz", "pitch", "yaw", "distance"]) if (!isFinite(snapshot.camera[key])) return false
    for (const p of snapshot.projectiles) {
        for (const key of ["x", "z", "y_", "damage", "speed"]) if (!isFinite(p[key])) return false
        if (!p.aim || !isFinite(p.aim.x) || !isFinite(p.aim.y) || !isFinite(p.aim.z) || p.speed <= 0) return false
    }
    return true
}
function applyFields(target, saved, names) {
    for (const name of names) if (saved[name] !== undefined) target[name] = clone(saved[name])
}
