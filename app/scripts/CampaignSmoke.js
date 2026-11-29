// Engine-level acceptance scenario. Only runs with --autotest-campaign and transient saves.
.pragma library
function check(value, message) { if (!value) throw new Error(message) }
function run(game, number, victory, navigationBlocked, checkpointOnly) {
    const ids = ["m4_ashlands", "m5_hammerfall", "m6_traitors_gate", "m7_broken_crown"]
    const id = ids[number - 4]
    game.startMission(id, "warrior")
    function entity(tag) { const e = game.entityByTag(tag); check(!!e, "missing entity " + tag); return e }
    function kill(tag) { const e = entity(tag); game.dealDamage(null, e, e.hp + 1) }
    function step() { game.stepMission(1 / 30) }
    if (!victory) {
        kill(number === 4 ? "escort_a" : "player_fortress")
        step()
        check(game.phase === "defeat", id + " defeat condition")
        return id + " defeat OK"
    }
    if (number === 4) {
        // A soldier arriving cannot substitute for the two original workers.
        const captain = entity("rukhar"); captain.x = 45; captain.z = 18
        step(); check(game.phase === "playing", "soldier must not complete escort")
        kill("warden_a"); kill("warden_b")
        check(entity("prisoner_a").team === "player", "first prisoner rescued")
        check(entity("prisoner_b").team === "player", "second prisoner rescued")
        check(!entity("cage_a").alive, "cage released")
        for (const tag of ["escort_a", "escort_b"]) { entity(tag).x = 45; entity(tag).z = 18 }
        step()
    } else if (number === 5) {
        check(navigationBlocked(32, 30), "gate blocks navigation before destruction")
        const captain = entity("rukhar"), before = captain.hp
        captain.x = 22; captain.z = 25
        game.stepTowers(1); game.stepProjectiles(1)
        check(captain.hp < before, "watchtower arrows damage nearby hostiles")
        captain.x = 24; captain.z = 46
        check(entity("matriarch").team === "neutral", "Brakka begins captive")
        kill("warden")
        check(entity("matriarch").team === "player", "Brakka becomes an ally")
        kill("outer_gate")
        check(!navigationBlocked(32, 30), "destroyed gate releases navigation")
        kill("tower_a"); kill("tower_b"); kill("enemy_fortress"); step()
    } else if (number === 6) {
        kill("mine_guard"); check(!!game.entityByTag("counter_captain"), "counterattack spawned")
        kill("counter_captain"); kill("outer_gate")
        const captain = entity("rukhar"); captain.x = 22; captain.z = 22
        step()
        check(entity("forward_base").team === "player", "forward base captured")
        check(entity("forward_base").productionEnabled, "forward production enabled")
        check(game.gatherCtx.findDropOff(captain).tag === "forward_base", "nearest captured drop-off used")
        captain.experience = 4; captain.abilityCooldown = 6
        game.economy.iron = 321; game.iron = 321
        game.fireProjectile(captain, entity("enemy_fortress"))
        const projectileCount = game.projectiles.length
        check(game.saveCheckpoint("acceptance"), "checkpoint save succeeds")
        game.economy.iron = 0; captain.experience = 0
        check(game.restoreCheckpoint(), "checkpoint restores")
        check(game.iron === 321, "checkpoint restores resources")
        check(entity("rukhar").experience === 4 && entity("rukhar").abilityCooldown === 6, "checkpoint restores veterancy and cooldowns")
        check(!entity("outer_gate").alive && !navigationBlocked(32, 30), "checkpoint preserves an open gate")
        check(entity("forward_base").team === "player", "checkpoint preserves captured ownership")
        check(game.projectiles.length === projectileCount && game.projectiles[0].target === entity("enemy_fortress"), "checkpoint restores projectile references")
        if (checkpointOnly) { check(game.saveCheckpoint("cross_process"), "cross-process save"); game.phase = "paused"; return "checkpoint saved for process restart" }
        kill("inner_gate"); kill("enemy_fortress"); step()
    } else {
        kill("outer_gate"); kill("supply_west")
        check(game.enemyProducer().tag === "supply_east", "backup enemy supply post remains active")
        kill("supply_east"); check(game.enemyProducer() === null, "both posts stop reinforcements")
        kill("inner_gate"); kill("varkul"); kill("tower_a"); kill("tower_b"); kill("enemy_fortress"); step()
    }
    check(game.phase === "victory", id + " objective sequence must win")
    return id + " victory OK"
}

// Mission 3 branch acceptance: state/event injection, not a combat balance playtest.
function runFoundry(game, mode, difficulty) {
    game.startMission("m3_hold", difficulty || "warrior")
    function entity(tag) { const e=game.entityByTag(tag);check(!!e,"missing "+tag);return e }
    function kill(tag) { const e=entity(tag);game.dealDamage(null,e,e.hp+1) }
    function step() { game.stepMission(1/30) }
    if (mode === "rush") {
        kill("enemy_fortress");step()
        check(game.phase === "victory","destroying producer before wave one must win once all troops are gone")
        check(game.objectives.byId.survive.current === 0,"rush must not invent completed waves")
        check(!game.entityByTag("assault_leader"),"rush must not require a boss that never spawned")
    } else if (mode === "survivors") {
        game.enemyAI.wavesLaunched=1
        const survivor=game.spawnUnit("orc_warrior","enemy",32,20,{tag:"remaining_raider"});survivor.inWave=true
        kill("enemy_fortress");step();check(game.phase === "playing","living raider must block victory")
        kill("remaining_raider");step();check(game.phase === "victory","last raider should finish counterattack route")
    } else if (mode === "lost_foundry" || mode === "lost_fortress") {
        kill(mode === "lost_foundry" ? "player_foundry" : "player_fortress")
        kill("enemy_fortress");step();check(game.phase === "defeat","protected building loss must not become victory")
    } else if (mode === "overlap") {
        game.enemyAI.wavesLaunched=3
        const raider=game.spawnUnit("orc_warrior","enemy",32,20,{tag:"overlap_raider"});raider.inWave=true
        game.stepWaves();check(game.objectives.byId.survive.current === 0,"living wave counted too early")
        kill("overlap_raider");game.stepWaves();check(game.objectives.byId.survive.current === 3,"overlapping waves undercounted")
        game.stepWaves();check(game.objectives.byId.survive.current === 3,"waves counted twice")
    } else if (mode === "defense") {
        game.objectives.byId.prepare.state="complete";game.objectives.rev++
        game.enemyAI.wavesLaunched=5;game.stepWaves()
        check(game.objectives.byId.survive.state === "complete","five cleared waves did not complete defense")
        check(entity("assault_leader").alive,"defensive route must spawn its leader")
        kill("assault_leader");step();check(game.phase === "victory","defensive route failed to win")
        check(entity("enemy_fortress").alive,"defensive route must not require fortress destruction")
    }
    return mode + " " + (difficulty || "warrior") + " OK"
}
