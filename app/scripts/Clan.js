.pragma library
.import "../config/balance.js" as Balance
.import "../missions/campaign.js" as CampaignDef

function build(campaign) {
    const ids = campaign.upgrades || []
    const accepted = []
    let budget = earned(campaign)
    for (const id of ids) {
        if (budget < Balance.clan.cost || accepted.includes(id) || !unlocked(accepted, id)) continue
        accepted.push(id)
        budget -= Balance.clan.cost
    }
    return accepted
}

function earned(campaign) {
    return CampaignDef.missions.filter(m => campaign.completed[m.id] === true).length * Balance.clan.reward
}

function available(campaign) { return earned(campaign) - build(campaign).length * Balance.clan.cost }

function prerequisites(id) {
    for (const branch of Balance.clan.branches) {
        const index = branch.indexOf(id)
        if (index === 0) return []
        if (index === 1 || index === 2) return [branch[0]]
        if (index === 3) return branch.slice(1, 3)
    }
    return null
}

function unlocked(ids, id) {
    const required = prerequisites(id)
    return required !== null && (!required.length || required.some(key => ids.includes(key)))
}

function buy(campaign, id) {
    const ids = build(campaign)
    if (ids.includes(id) || !unlocked(ids, id) || available(campaign) < Balance.clan.cost) return false
    campaign.upgrades = ids.concat(id)
    return true
}

function carry(base) { return base * (1 + Balance.clan.carry) }
function warrior(unit) { return unit.team === "player" && unit.typeId === "orc_warrior" }
function warriorLength() { return Balance.units.orc_warrior.radius * 2 }
function bannerRadius() { return warriorLength() * Balance.clan.bannerLengths }
function frontlineDamage(unit, attacker, owned) {
    if (!attacker || !warrior(unit)) return 1
    let multiplier = owned.includes("hold_the_line") && unit.clanStill >= Balance.clan.stanceSeconds ? 1 - Balance.clan.stanceReduction : 1
    const dx = attacker.x - unit.x, dz = attacker.z - unit.z
    const length = Math.hypot(dx, dz)
    const heading = unit.heading * Math.PI / 180
    if (owned.includes("iron_shields") && length > 0 &&
            (dx * Math.sin(heading) + dz * Math.cos(heading)) / length >= Math.cos(Balance.clan.frontalArc * Math.PI / 360) - 1e-9)
        multiplier *= 1 - Balance.clan.frontalReduction
    return multiplier
}
