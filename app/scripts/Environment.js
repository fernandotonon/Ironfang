.pragma library

// Simulation and rendering share the timing of visibly telegraphed hazards.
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

function terrainHeight(x, z, width, depth) {
    const dx = Math.max(0, -x, x - width)
    const dz = Math.max(0, -z, z - depth)
    const distance = Math.hypot(dx, dz)
    const blend = Math.min(distance / 12, 1)
    const relief = 1.8 + 2.8 * Math.sin(x * 0.20 + z * 0.12)
                   + 2.0 * Math.cos(z * 0.24 - x * 0.11)
                   + 3.0 * Math.sin(x * 0.07 - z * 0.09)
    return blend * blend * (3 - 2 * blend) * relief
}

function terrainMesh(width, depth) {
    const xSamples = terrainSamples(width)
    const zSamples = terrainSamples(depth)
    const positions = [], normals = [], uvs = [], indices = []
    const columns = xSamples.length
    for (let row = 0; row < zSamples.length; row++) {
        const z = zSamples[row]
        for (let column = 0; column < columns; column++) {
            const x = xSamples[column]
            const height = terrainHeight(x, z, width, depth)
            positions.push(Qt.vector3d(x, height, z))
            uvs.push(Qt.vector2d(x / width, 1 - z / depth))
            // Central differences give smooth lighting across the slopes.
            const step = 0.1
            const dx = terrainHeight(x + step, z, width, depth) - terrainHeight(x - step, z, width, depth)
            const dz = terrainHeight(x, z + step, width, depth) - terrainHeight(x, z - step, width, depth)
            normals.push(Qt.vector3d(-dx, 2 * step, -dz).normalized())
            if (row > 0 && column > 0) {
                const corner = row * columns + column
                indices.push(corner - columns - 1, corner - 1, corner - columns,
                             corner - columns, corner - 1, corner)
            }
        }
    }
    return { positions, normals, uvs, indices }
}

function terrainSamples(size) {
    const outside = [2, 5, 8, 11, 14, 18, 22, 26, 30, 35, 40, 46, 52, 60, 70, 82, 96, 112, 132, 156]
    const interiorSegments = Math.ceil(size / 4)
    return outside.map(distance => -distance).reverse()
                  .concat(Array.from({ length: interiorSegments + 1 }, (_, i) => size * i / interiorSegments),
                          outside.map(distance => size + distance))
}
