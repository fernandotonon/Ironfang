// Deterministic, visibly telegraphed hazards. Simulation and rendering share this phase function.
.pragma library
function phase(hazard, time) {
    const cycle = hazard.cycle || 8
    const moment = ((time + (hazard.offset || 0)) % cycle + cycle) % cycle
    if (moment < (hazard.warning || 2)) return "warning"
    if (moment < (hazard.warning || 2) + (hazard.active || 2)) return "active"
    return "cool"
}
function step(hazards, units, time, dt, damage) {
    for (const h of hazards) {
        if (phase(h, time) !== "active") continue
        for (const u of units) {
            if (!u.alive || u.team === "neutral") continue
            const dx = u.x - h.x, dz = u.z - h.z
            if (dx * dx + dz * dz <= h.radius * h.radius) damage(u, h.damagePerSecond * dt)
        }
    }
}
