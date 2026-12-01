// Ironfang balance - every gameplay number lives here (see docs/balancing.md).
// Units: metres, seconds, hit points, iron.
.pragma library

var MELEE = 0                         // range 0 = melee (contact distance = radii + meleeReach)
var meleeReach = 0.5

var units = {
    goblin_worker: {
        name: "Goblin Worker", cost: 50, buildTime: 7,
        hp: 45, damage: 3, range: MELEE, cooldown: 1.2, speed: 3.4, radius: 0.45,
        carry: 10, gatherTime: 2.6,
        producedBy: "clan_fortress", role: "worker"
    },
    orc_warrior: {
        name: "Orc Warrior", cost: 80, buildTime: 9,
        hp: 110, damage: 14, range: MELEE, cooldown: 1.1, speed: 3.2, radius: 0.55,
        producedBy: "war_foundry", role: "melee"
    },
    orc_archer: {
        name: "Orc Archer", cost: 110, buildTime: 11,
        hp: 65, damage: 10, range: 7, cooldown: 1.5, speed: 3.0, radius: 0.5,
        projectileSpeed: 22, preferredRange: 5.5,
        producedBy: "war_foundry", role: "ranged"
    },
    ironhide_ogre: {
        name: "Ironhide Ogre", cost: 280, buildTime: 20,
        hp: 400, damage: 40, range: MELEE, cooldown: 2.0, speed: 2.3, radius: 0.8,
        buildingDamageMultiplier: 2.5,
        producedBy: "war_foundry", role: "siege"
    }
}

var buildings = {
    clan_fortress:  { name: "Clan Fortress",  hp: 2500, produces: ["goblin_worker"], footprint: { w: 10, d: 10 }, dropOff: true },
    war_foundry:    { name: "War Foundry",    hp: 1400, produces: ["orc_warrior", "orc_archer", "ironhide_ogre"], footprint: { w: 8, d: 8 } },
    enemy_fortress: { name: "Enemy Fortress", hp: 2500, produces: [], footprint: { w: 10, d: 10 }, enemyProducer: true },
    enemy_outpost:  { name: "Bloodmaw Outpost", hp: 900, produces: [], footprint: { w: 6, d: 6 }, enemyProducer: true },
    watchtower:     { name: "Watchtower",     hp: 500, damage: 8, range: 9, cooldown: 1.8, projectileSpeed: 22, produces: [], footprint: { w: 3, d: 3 } },
    gate:           { name: "Bloodmaw Gate",  hp: 1200, produces: [], footprint: { w: 8, d: 2 }, destructible: true },   // M5+: blocks the path until destroyed
    prisoner_cage:  { name: "Prisoner Cage",  hp: 0,    produces: [], footprint: { w: 3, d: 3 }, obstacle: true, rescue: true },   // M4: rescue objective
    steam_vent:     { name: "Steam Vent",     hp: 0,    produces: [], footprint: { w: 4, d: 4 }, obstacle: true, hazard: true },   // M4: telegraphed hazard
    ruined_foundry: { name: "Ruined Foundry", hp: 700,  produces: [], footprint: { w: 8, d: 8 } },                                  // visual of a cold foundry (also war_foundry's ruined look)
    iron_crown:     { name: "Iron Crown",     hp: 0,    produces: [], footprint: { w: 2, d: 2 }, obstacle: true },                  // prop: epilogue / codex
    iron_scrap:     { name: "Iron Scrap", hp: 0, produces: [], resource: true },
    iron_deposit:   { name: "Iron Deposit",   hp: 0,    produces: [], footprint: { w: 4, d: 4 }, iron: 600, resource: true },
    rocks_large:    { name: "Rocks",          hp: 0,    produces: [], footprint: { w: 5, d: 4 }, obstacle: true },
    rocks_small:    { name: "Rocks",          hp: 0,    produces: [], footprint: { w: 3, d: 3 }, obstacle: true },
    dead_tree:      { name: "Dead Ironwood",  hp: 0,    produces: [], footprint: { w: 3, d: 3 }, obstacle: true },
    broken_cart:    { name: "Broken Cart",    hp: 0,    produces: [], footprint: { w: 4, d: 3 }, obstacle: true }
}

var match = {
    startIron: 150,
    startWorkers: 3,
    startWarriors: 1,
    assistRadius: 12,
    aggroRadius: 9,                   // auto-acquire targets within this distance
    leashRadius: 16,                  // stop chasing beyond this from where the chase started
    deathLinger: 2.4,                 // seconds a corpse stays (Death clip length)
    repathInterval: 0.5,
    simStep: 1 / 30
}

// Enemy: passive income instead of a worker economy (documented simplification). The AI
// spends it on a rotation of units and attacks in waves that grow over the match.
var enemy = {
    passiveIncomePerSecond: 2.4,      // ~145 iron/min, comparable to 3 busy workers
    startIron: 200,
    firstWaveDelay: 110,              // seconds before the first attack leaves
    waveInterval: 85,                 // seconds between waves
    waveBaseSize: 3,                  // units in the first wave
    waveGrowth: 1,                    // +units per wave
    waveMaxSize: 12,
    ogreEveryNthWave: 3,              // an ogre joins every 3rd wave
    productionOrder: ["orc_warrior", "orc_warrior", "orc_archer"],
    garrisonMin: 2,                   // defenders that never leave the fortress
    rallyOffset: { x: -8, z: 8 }      // where produced units gather relative to the fortress
}

// Story / Warrior / Warchief (docs/story-and-campaign.md). Mission definitions may override any
// value per difficulty (docs/mission-format.md); these are the campaign-wide defaults.
//   incomeScale, waveGrowth, waveInterval  -> EnemyAI.create
//   startIronScale                         -> Mission.load (player.iron unless the mission overrides)
//   enemyHpScale, enemyDamageScale         -> applied to enemy units when spawned
//   firstWaveDelayScale                    -> EnemyAI first wave
//   timerScale                             -> optional-objective / medal time targets (Campaign.js)
var difficulty = {
    story:    { incomeScale: 0.7,  waveGrowth: 0, waveInterval: 110, firstWaveDelayScale: 1.4, startIronScale: 1.6, enemyHpScale: 0.8, enemyDamageScale: 0.75, timerScale: 1.5 },
    warrior:  { incomeScale: 1.0,  waveGrowth: 1, waveInterval: 85,  firstWaveDelayScale: 1.0, startIronScale: 1.0, enemyHpScale: 1.0, enemyDamageScale: 1.0,  timerScale: 1.0 },
    warchief: { incomeScale: 1.35, waveGrowth: 2, waveInterval: 70,  firstWaveDelayScale: 0.8, startIronScale: 0.7, enemyHpScale: 1.1, enemyDamageScale: 1.15, timerScale: 0.85 }
}
var difficultyOrder = ["story", "warrior", "warchief"]
var defaultDifficulty = "warrior"

function difficultyFor(name) { return difficulty[name] || difficulty[defaultDifficulty] }

function unit(typeId) { return units[typeId] }
function building(typeId) { return buildings[typeId] }

// Tactical actions use existing units and animation clips; no separate hero subsystem.
var abilities = {
    orc_warrior: { id: "guard", duration: 8, cooldown: 18, damageTaken: 0.5, speedScale: 0.65 },
    orc_archer: { id: "focus", duration: 8, cooldown: 20, bonusDamage: 0.5 },
    ironhide_ogre: { id: "smash", radius: 3.5, damage: 45, buildingDamage: 100, cooldown: 22 },
    goblin_worker: { id: "repair", range: 4, heal: 180, cost: 35, cooldown: 25 }
}

var veterancy = { thresholds: [0, 3, 8], damagePerRank: 0.1 }

var clan = {
    reward: 100, cost: 100,
    carry: 0.25, loadedSpeed: 0.20, scrapFraction: 0.10,
    deliveries: 5, chestFraction: 0.50,
    frontalReduction: 0.15, frontalArc: 120,
    stanceReduction: 0.15, stanceSeconds: 2, movementEpsilon: 0.003,
    advanceLengths: 3, staggerSeconds: 0.75, breakthroughCooldown: 8,
    bannerLengths: 4, bannerSeconds: 12, bannerSpeed: 0.25,
    branches: [
        ["deep_pockets", "trail_runners", "scrap_pickers", "war_chest"],
        ["iron_shields", "hold_the_line", "breakthrough", "rally_banner"]
    ]
}
