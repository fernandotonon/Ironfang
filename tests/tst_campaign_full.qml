import QtQuick
import QtTest
import "../app/scripts/Mission.js" as Mission
import "../app/scripts/Campaign.js" as Campaign
import "../app/scripts/Save.js" as Save
import "../app/scripts/Triggers.js" as Triggers
import "../app/scripts/Environment.js" as Environment

TestCase {
    name: "CompleteCampaign"
    function test_all_seven_missions_validate_on_every_difficulty() {
        compare(Campaign.missions().length, 7)
        for (const entry of Campaign.missions()) {
            verify(entry.definition !== null, entry.id)
            compare(Mission.validate(entry.definition), [], entry.id)
            for (const difficulty of ["story", "warrior", "warchief"]) {
                const mission = Mission.load(entry.definition, difficulty)
                verify(mission.entities.length > 0)
                verify(mission.objectives.some(o => o.primary))
                verify(!!mission.outcome.victory && !!mission.outcome.defeat)
            }
        }
        const progress = Save.emptyProgress()
        for (const entry of Campaign.missions()) {
            verify(Campaign.isUnlocked(progress, entry.id))
            progress.campaign.completed[entry.id] = true
        }
        verify(Campaign.campaignComplete(progress))
        compare(Campaign.nextMission(progress), "")
    }
    function test_region_fires_when_gate_opens_while_unit_is_already_inside() {
        let gate = false, count = 0
        const escort = {x: 5, z: 5, alive: true, team: "player"}
        const state = Triggers.create([{id: "safe", requires: ["rescue"], when: {type: "unitEnteredRegion", tag: "escort", team: "player", region: {x: 0, z: 0, w: 10, d: 10}}, actions: [{type: "safe"}]}])
        const ctx = {query: {entityByTag: () => escort}, objectiveComplete: () => gate, actions: {safe: () => count++}}
        Triggers.step(state, 1, ctx)
        compare(count, 0)
        gate = true
        Triggers.step(state, 1, ctx)
        compare(count, 1)
        Triggers.step(state, 1, ctx)
        compare(count, 1)
    }
    function test_escort_region_checks_the_named_worker() {
        let safe = false
        const worker = {x: 20, z: 20, team: "player", alive: true}
        const soldier = {x: 5, z: 5, team: "player", alive: true}
        const s = Triggers.create([{when: {type: "unitEnteredRegion", tag: "worker", team: "player", region: {x: 0, z: 0, w: 10, d: 10}}, actions: [{type: "safe"}]}])
        const ctx = {query: {entityByTag: () => worker, units: () => [worker, soldier]}, actions: {safe: () => safe = true}}
        Triggers.step(s, 1, ctx); verify(!safe)
        worker.x = 5; worker.z = 5
        Triggers.step(s, 1, ctx); verify(safe)
    }
    function test_steam_is_telegraphed_and_only_damages_during_eruption() {
        const vent = {x: 0, z: 0, radius: 4, cycle: 8, warning: 2, active: 2, damagePerSecond: 12}
        compare(Environment.phase(vent, 0), "warning")
        compare(Environment.phase(vent, 2), "active")
        compare(Environment.phase(vent, 4), "cool")
        compare(Environment.phase(vent, 8), "warning")
        const units = [{x: 1, z: 0, team: "player", alive: true, hp: 45}, {x: 10, z: 0, team: "player", alive: true, hp: 45}, {x: 1, z: 0, team: "neutral", alive: true, hp: 45}]
        const damage = (u, n) => u.hp -= n
        Environment.step([vent], units, 1, 1, damage)
        compare(units[0].hp, 45)
        Environment.step([vent], units, 2, 1, damage)
        compare(units[0].hp, 33)
        compare(units[1].hp, 45)
        compare(units[2].hp, 45)
    }
}
