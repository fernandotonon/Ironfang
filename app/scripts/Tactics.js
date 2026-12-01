// Shared engagement rules used by the live controller and rule tests.
.pragma library
.import "Combat.js" as Combat
.import "../config/balance.js" as Balance

function reset(unit) {
    unit.target = null; unit.primaryTarget = null; unit.escortTarget = null
    unit.autoAcquired = false; unit.chaseOrigin = null; unit.returning = false
    unit.repathTimer = 0; unit.blockedFor = 0; unit.orderPoint = null
}
function arrived(unit) {
    if (unit.order === "move") { unit.order = "idle"; unit.orderPoint = null }
}
function engage(unit, target) {
    if (unit.order === "idle") unit.order = "attack"
    if (!unit.autoAcquired || !unit.chaseOrigin) unit.chaseOrigin = {x: unit.x, z: unit.z}
    unit.autoAcquired = true; unit.target = target; unit.repathTimer = 0
}
function alert(victim, attacker, allies) {
    if (!Combat.isValidTarget(attacker) || !Combat.isHostile(victim, attacker)) return
    for (const ally of allies) {
        if (!ally.alive || ally.team !== victim.team || ally.typeId === "goblin_worker" || ally.returning) continue
        if (ally.order !== "idle" && ally.order !== "escort" && !(ally.order === "attack" && ally.autoAcquired)) continue
        if (ally.target && Combat.isValidTarget(ally.target)) continue
        if (Combat.dist(ally, victim) > Balance.match.assistRadius) continue
        if (ally.guardOrigin && ally.team === "enemy" && !ally.inWave && Combat.dist(ally.guardOrigin, attacker) > Balance.match.leashRadius) continue
        engage(ally, attacker)
    }
}
function threat(unit, candidates, radius, unitsOnly) {
    const soldiers = candidates.filter(c => !c.isBuilding)
    return Combat.acquireTarget(unit, soldiers, radius) || (unitsOnly ? null : Combat.acquireTarget(unit, candidates, radius))
}
function resume(unit) {
    if (unit.order !== "move") unit.stop()
    unit.target = null; unit.autoAcquired = false; unit.chaseOrigin = null; unit.repathTimer = 0; unit.blockedFor = 0
    if (unit.order === "attack") unit.order = "idle"
}
function moveToward(unit, point, dt) {
    unit.repathTimer -= dt
    if (unit.repathTimer > 0) return
    unit.repathTimer = Balance.match.repathInterval
    unit.moveTo(point)
}
function returnFromChase(unit) {
    const origin = unit.guardOrigin && unit.team === "enemy" && !unit.inWave ? unit.guardOrigin : unit.chaseOrigin
    resume(unit)
    if (unit.order === "attackMove" && Combat.isValidTarget(unit.primaryTarget)) unit.target = unit.primaryTarget
    else if (unit.order === "idle" && origin) { unit.returning = true; unit.moveTo(origin) }
}
function step(unit, dt, scan, candidates, fire, canWalk, attackSpeed) {
    if (!unit.alive || unit.team === "neutral") return
    unit.cooldown = Math.max(0, unit.cooldown - dt * (attackSpeed || 1))
    if (unit.order === "move" && !unit.path.length) arrived(unit)
    if (unit.order === "escort" && (!unit.escortTarget || !unit.escortTarget.alive || unit.escortTarget.team !== unit.team)) {
        unit.escortTarget = null
        if (unit.order === "escort") { resume(unit); unit.order = "idle"; unit.stop() }
    }
    if (unit.primaryTarget && (!Combat.isValidTarget(unit.primaryTarget) || !Combat.isHostile(unit, unit.primaryTarget))) unit.primaryTarget = null
    if (unit.target && (!Combat.isValidTarget(unit.target) || !Combat.isHostile(unit, unit.target))) resume(unit)
    if (unit.returning && (!unit.path.length || (unit.guardOrigin && Combat.dist(unit, unit.guardOrigin) < 2))) unit.returning = false
    // Escort soldiers protect their charge without chasing an ambush across the map.
    if (unit.order === "escort" && unit.escortTarget && unit.target && Combat.dist(unit, unit.escortTarget) > 10) resume(unit)
    const marching = unit.order === "move"
    const autonomous = unit.order === "idle" || unit.order === "attackMove" || unit.order === "escort" || (unit.order === "attack" && unit.autoAcquired)
    if (scan && unit.typeId !== "goblin_worker" && (autonomous || marching) && !unit.returning && !(unit.order === "escort" && unit.escortTarget && Combat.dist(unit, unit.escortTarget) > 10)) {
        const near = threat(unit, candidates, marching ? Combat.attackRange(unit.stats) + 0.1 : Balance.match.aggroRadius, marching)
        if (near && (marching || !unit.target || !near.isBuilding || unit.target.isBuilding)) {
            if (marching) { unit.target = near; unit.autoAcquired = true }
            else if (near !== unit.target || unit.order === "idle") engage(unit, near)
        }
    }
    if (!unit.target && unit.order === "attackMove" && unit.primaryTarget) unit.target = unit.primaryTarget
    if (unit.target) {
        const target = unit.target
        // Keep explicit move/retreat commands: only attack enemies already in weapon reach.
        if (marching && !Combat.inRange(unit, unit.stats, target)) { unit.target = null; unit.autoAcquired = false; return }
        const anchor = unit.team === "enemy" && !unit.inWave ? unit.guardOrigin : unit.chaseOrigin
        if (unit.autoAcquired && !marching && anchor && Combat.dist(unit, anchor) > Balance.match.leashRadius) { returnFromChase(unit); return }
        if (Combat.inRange(unit, unit.stats, target)) {
            unit.blockedFor = 0
            if (!marching && unit.path.length) unit.stop()
            if (!marching) unit.lookAt(target)
            if (unit.cooldown <= 0) { unit.cooldown = unit.stats.cooldown; unit.play("Attack"); fire(unit, target) }
        } else {
            moveToward(unit, Combat.approachPoint(unit, target, unit.stats.range > 0 ? (unit.stats.preferredRange || unit.stats.range * 0.8) : Balance.meleeReach * 0.6), dt)
            unit.blockedFor = unit.path.length ? 0 : unit.blockedFor + dt
            if (unit.autoAcquired && unit.blockedFor > 3) returnFromChase(unit)
        }
        return
    }
    if (unit.order === "attack" || (unit.order === "attackMove" && !unit.primaryTarget && !unit.orderPoint)) unit.order = "idle"
    if (unit.returning) return
    if (unit.order === "escort" && unit.escortTarget) {
        if (Combat.gap(unit, unit.escortTarget) > 2) moveToward(unit, Combat.approachPoint(unit, unit.escortTarget, 1.5), dt)
        else if (unit.path.length) unit.stop()
    } else if (unit.order === "attackMove" && unit.orderPoint) {
        if (Combat.dist(unit, unit.orderPoint) < 1) { unit.order = "idle"; unit.orderPoint = null; unit.stop() }
        else moveToward(unit, unit.orderPoint, dt)
    } else if (unit.team === "enemy" && unit.order === "idle" && !unit.inWave && unit.guardOrigin) {
        // Local patrols stay inside their defended region; waves retain their own orders.
        unit.patrolTimer -= dt
        if (unit.patrolTimer <= 0 && !unit.path.length) {
            const offsets = [[2,0],[0,2],[-2,0],[0,-2]]
            const offset = offsets[unit.patrolIndex % offsets.length]
            unit.patrolIndex++; unit.patrolTimer = 2 + (unit.entityId % 5) * 0.2
            const point = {x: unit.guardOrigin.x + offset[0], z: unit.guardOrigin.z + offset[1]}
            if (!canWalk || canWalk(point)) unit.moveTo(point)
        }
    }
}
