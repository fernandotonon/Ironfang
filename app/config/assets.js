// Asset indirection: gameplay code refers to type ids only. Replace a placeholder by pointing
// `model` at a balsam-imported QML file (see docs/asset-pipeline.md).
// A JS module (not JSON) because XMLHttpRequest cannot read qrc:/ resources by default, while
// `import "config/assets.js"` works from resources, files and HTTP alike.
//   scale      metres per model unit (TRELLIS.2 output is normalised to a ~1 unit box)
//   footOffset model-space distance from the origin down to the feet/base (lifts it to y = 0)
//   yawOffset  degrees, for models that do not face +Z
//   status     placeholder | qtmesheditor
.pragma library

var units = {
    goblin_worker: {
        displayName: "Goblin Worker", model: "assets/runtime/goblin/Goblin.qml", status: "qtmesheditor",
        // TRELLIS.2 / UniRig Walk faces -Z; game forward is +Z → yawOffset 180
        scale: 1.35, footOffset: 0.39, yawOffset: 180, portrait: "#7fa64a",
        clips: { idle: "Idle", walk: "Walk", attack: "Attack", hit: "Hit", death: "Death", gather: "Gather" }
    },
    orc_warrior: {
        displayName: "Orc Warrior", model: "assets/runtime/orc/Orc.qml", status: "qtmesheditor",
        scale: 1.8, footOffset: 0.51, yawOffset: 180, portrait: "#5b7a3a",
        clips: { idle: "Idle", walk: "Walk", attack: "Attack", hit: "Hit", death: "Death" }
    },
    orc_archer: {
        displayName: "Orc Archer", model: "assets/runtime/orc_archer/OrcArcher.qml", status: "qtmesheditor",
        scale: 1.75, footOffset: 0.51, yawOffset: 180, portrait: "#6b8a4a",
        clips: { idle: "Idle", walk: "Walk", attack: "Attack", hit: "Hit", death: "Death" }
    },
    ironhide_ogre: {
        displayName: "Ironhide Ogre", model: "assets/runtime/ogre/Ogre.qml", status: "qtmesheditor",
        scale: 2.7, footOffset: 0.43, yawOffset: 180, portrait: "#8a6a4a",
        clips: { idle: "Idle", walk: "Walk", attack: "Attack", hit: "Hit", death: "Death" }
    },
    placeholder: {
        displayName: "Placeholder", model: "", status: "placeholder",
        scale: 1.0, footOffset: 0, yawOffset: 0, portrait: "#777", clips: {}
    }
}

var buildings = {
    clan_fortress:  { displayName: "Clan Fortress",  model: "assets/runtime/clan_fortress/ClanFortress.qml", status: "qtmesheditor", scale: 10,  footOffset: 0.30, yawOffset: 180, portrait: "#8a5a3a" },
    war_foundry:    { displayName: "War Foundry",    model: "assets/runtime/war_foundry/WarFoundry.qml",     status: "qtmesheditor", scale: 8,   footOffset: 0.36, yawOffset: 270, portrait: "#7a4a3a",
                      ruinedModel: "assets/runtime/ruined_foundry/RuinedFoundry.qml", ruinedScale: 8, ruinedFootOffset: 0.32, ruinedYawOffset: 270 },
    enemy_fortress: { displayName: "Bloodmaw Fortress", model: "assets/runtime/bloodmaw_fortress/BloodmawFortress.qml", status: "qtmesheditor", scale: 10, footOffset: 0.33, yawOffset: 0, portrait: "#8a3a3a" },
    iron_deposit:   { displayName: "Iron Deposit",   model: "assets/runtime/iron_deposit/IronDeposit.qml",   status: "qtmesheditor", scale: 4,   footOffset: 0.26, yawOffset: 180, portrait: "#6a6a70" },
    rocks_large:    { displayName: "Rocks",          model: "assets/runtime/large_rocks/LargeRocks.qml",     status: "qtmesheditor", scale: 5,   footOffset: 0.46, yawOffset: 180, portrait: "#606064" },
    rocks_small:    { displayName: "Rocks",          model: "assets/runtime/small_rocks/SmallRocks.qml",     status: "qtmesheditor", scale: 3,   footOffset: 0.26, yawOffset: 180, portrait: "#606064" },
    dead_tree:      { displayName: "Dead Ironwood",  model: "assets/runtime/dead_tree/DeadIronwoodtree.qml", status: "qtmesheditor", scale: 6,   footOffset: 0.51, yawOffset: 180, portrait: "#4a3a30" },
    // Bloodmaw set (generated 2026-09-07 from the new concept images)
    enemy_outpost:  { displayName: "Bloodmaw Outpost", model: "assets/runtime/bloodmaw_outpost/BloodmawOutpost.qml", status: "qtmesheditor", scale: 6, footOffset: 0.51, yawOffset: 0, portrait: "#8a3a3a" },
    watchtower:     { displayName: "Watchtower",       model: "assets/runtime/watchtower/Watchtower.qml",            status: "qtmesheditor", scale: 7, footOffset: 0.51, yawOffset: 180, portrait: "#7a4a3a" },
    gate:           { displayName: "Bloodmaw Gate",    model: "assets/runtime/gate/BloodmawGate.qml",                status: "qtmesheditor", scale: 8, footOffset: 0.25, yawOffset: 180, portrait: "#6a4a3a" },
    prisoner_cage:  { displayName: "Prisoner Cage",    model: "assets/runtime/prisoner_cage/PrisonerCage.qml",       status: "qtmesheditor", scale: 3, footOffset: 0.45, yawOffset: 180, portrait: "#5a4a3a" },
    steam_vent:     { displayName: "Steam Vent",       model: "assets/runtime/steam_vent/SteamVent.qml",             status: "qtmesheditor", scale: 4, footOffset: 0.20, yawOffset: 180, portrait: "#6a5a4a" },
    ruined_foundry: { displayName: "Ruined Foundry",   model: "assets/runtime/ruined_foundry/RuinedFoundry.qml",     status: "qtmesheditor", scale: 8, footOffset: 0.32, yawOffset: 270, portrait: "#5a4a40" },
    iron_crown:     { displayName: "Iron Crown",       model: "assets/runtime/iron_crown/IronCrown.qml",             status: "qtmesheditor", scale: 2, footOffset: 0.32, yawOffset: 180, portrait: "#8a7a5a" },
    broken_cart:    { displayName: "Broken Cart",    model: "assets/runtime/broken_cart/BrokenCart.qml",     status: "qtmesheditor", scale: 4,   footOffset: 0.22, yawOffset: 180, portrait: "#5a4a3a" }
}

var projectiles = {
    arrow: { model: "assets/runtime/arrow/Arrow.qml", status: "qtmesheditor", scale: 0.9, footOffset: 0, yawOffset: 180 }
}

function unit(typeId) { return units[typeId] || units["placeholder"] }
function building(typeId) { return buildings[typeId] || null }

// Small model renders keep selection and production consistent with the battlefield.
var icons = {"goblin_worker": "assets/runtime/icons/goblin_worker.png", "orc_warrior": "assets/runtime/icons/orc_warrior.png", "orc_archer": "assets/runtime/icons/orc_archer.png", "ironhide_ogre": "assets/runtime/icons/ironhide_ogre.png", "clan_fortress": "assets/runtime/icons/clan_fortress.png", "war_foundry": "assets/runtime/icons/war_foundry.png", "enemy_fortress": "assets/runtime/icons/enemy_fortress.png", "enemy_outpost": "assets/runtime/icons/enemy_outpost.png", "iron_deposit": "assets/runtime/icons/iron_deposit.png", "watchtower": "assets/runtime/icons/watchtower.png", "gate": "assets/runtime/icons/gate.png", "prisoner_cage": "assets/runtime/icons/prisoner_cage.png", "steam_vent": "assets/runtime/icons/steam_vent.png", "ruined_foundry": "assets/runtime/icons/ruined_foundry.png", "iron_crown": "assets/runtime/icons/iron_crown.png", "rocks_large": "assets/runtime/icons/rocks_large.png", "rocks_small": "assets/runtime/icons/rocks_small.png", "dead_tree": "assets/runtime/icons/dead_tree.png", "broken_cart": "assets/runtime/icons/broken_cart.png"}
function icon(typeId) { return icons[typeId] || "" }
