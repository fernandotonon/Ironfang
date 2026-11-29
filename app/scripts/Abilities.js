// One contextual ability per unit type. Rules stay independent of QML.
.pragma library
.import "../config/balance.js" as Balance

function definition(typeId) { return Balance.abilities[typeId] || null }
function rank(experience) { return experience >= Balance.veterancy.thresholds[2] ? 2 : experience >= Balance.veterancy.thresholds[1] ? 1 : 0 }
function damageMultiplier(unit) {
    return 1 + rank(unit.experience || 0) * Balance.veterancy.damagePerRank
        + (unit.typeId === "orc_archer" && unit.abilityActive > 0 ? Balance.abilities.orc_archer.bonusDamage : 0)
}
function incomingMultiplier(unit) {
    return unit.typeId === "orc_warrior" && unit.abilityActive > 0 ? Balance.abilities.orc_warrior.damageTaken : 1
}
function step(unit, dt) {
    unit.abilityCooldown = Math.max(0, unit.abilityCooldown - dt)
    unit.abilityActive = Math.max(0, unit.abilityActive - dt)
    unit.speed = unit.stats.speed * (unit.typeId === "orc_warrior" && unit.abilityActive > 0 ? Balance.abilities.orc_warrior.speedScale : 1)
}
function status(unit, ctx) {
    const def = definition(unit.typeId)
    if (!def || !unit.alive || unit.team !== "player") return {ready: false, reason: "ability.unavailable", seconds: 0}
    if (unit.abilityCooldown > 0) return {ready: false, reason: "ability.cooldown", seconds: Math.ceil(unit.abilityCooldown)}
    if (def.cost && ctx.iron() < def.cost) return {ready: false, reason: "ability.iron", seconds: 0}
    if (unit.typeId === "goblin_worker" && !ctx.repairTarget(unit, def.range)) return {ready: false, reason: "ability.no_repair", seconds: 0}
    if (unit.typeId === "ironhide_ogre" && !ctx.targets(unit, def.radius).length) return {ready: false, reason: "ability.no_enemy", seconds: 0}
    return {ready: true, reason: "ability." + def.id + ".note", seconds: 0}
}
function cast(unit, ctx) {
    if (!status(unit, ctx).ready) return false
    const def = definition(unit.typeId)
    if (unit.typeId === "goblin_worker") {
        const target = ctx.repairTarget(unit, def.range)
        if (!target || !ctx.spend(def.cost)) return false
        target.hp = Math.min(target.maxHp, target.hp + def.heal)
    } else if (unit.typeId === "ironhide_ogre") {
        for (const target of ctx.targets(unit, def.radius)) ctx.damage(unit, target, target.isBuilding ? def.buildingDamage : def.damage)
    } else unit.abilityActive = def.duration
    unit.abilityCooldown = def.cooldown
    return true
}
